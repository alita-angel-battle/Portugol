programa
{
	// Dia 01 · Nível 3 · Ciclo de vida da conta: cadastro, confirmação por e-mail,
	// login com bloqueio e recuperação de senha.
	// GABARITO: só abra depois de tentar no caderno!

	inclua biblioteca Texto --> tx
	inclua biblioteca Util --> u
	inclua biblioteca Tipos --> tp

	// ===== Configuração =====
	const logico MODO_DEMO = falso              // verdadeiro: todo código enviado é 123456 (ambiente de testes)
	const inteiro MAX_USUARIOS = 20
	const inteiro MAX_EMAILS = 50
	const inteiro TAMANHO_LOG = 200
	const inteiro MAX_TENTATIVAS = 3            // erros de senha antes de cada bloqueio
	const inteiro MAX_BLOQUEIOS = 3             // no 3º estouro a conta trava
	const inteiro BLOQUEIO_BASE_SEG = 5         // 5 s, 10 s, 20 s...
	const inteiro VALIDADE_CODIGO_MS = 300000   // códigos valem 5 minutos
	const inteiro MAX_TENTATIVAS_CODIGO = 3     // erros de código antes de o código ser invalidado
	const inteiro TAMANHO_MINIMO_SENHA = 8
	const inteiro TAMANHO_SALT = 8

	// ===== Resultados da validação de código (em Java: um enum) =====
	const inteiro CODIGO_OK = 0
	const inteiro CODIGO_INEXISTENTE = 1
	const inteiro CODIGO_EXPIRADO = 2
	const inteiro CODIGO_ESGOTADO = 3
	const inteiro CODIGO_INCORRETO = 4

	// ===== Hash =====
	const cadeia MINUSCULAS = "abcdefghijklmnopqrstuvwxyz"
	const cadeia MAIUSCULAS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
	const cadeia DIGITOS = "0123456789"
	const cadeia ESPECIAIS = "!@#$%&*()-_=+.,;:?/"
	const cadeia ALFABETO = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%&*()-_=+.,;:?/"
	const inteiro MODULO_HASH = 1000003

	// ===== Tabela "usuarios" (vetores paralelos: a posição i de cada vetor é o usuário i) =====
	inteiro total_usuarios = 0
	cadeia emails[MAX_USUARIOS]
	cadeia salts[MAX_USUARIOS]
	inteiro hashes_senha[MAX_USUARIOS]
	logico email_confirmado[MAX_USUARIOS]
	inteiro tentativas[MAX_USUARIOS]
	inteiro bloqueios[MAX_USUARIOS]
	inteiro bloqueado_ate[MAX_USUARIOS]         // em ms; 0 = sem bloqueio
	logico travado[MAX_USUARIOS]

	// ===== Tabela "codigos" (um de confirmação e um de recuperação por usuário) =====
	inteiro hash_codigo_conf[MAX_USUARIOS]
	inteiro expira_codigo_conf[MAX_USUARIOS]    // 0 = nenhum código ativo
	inteiro erros_codigo_conf[MAX_USUARIOS]
	inteiro hash_codigo_rec[MAX_USUARIOS]
	inteiro expira_codigo_rec[MAX_USUARIOS]
	inteiro erros_codigo_rec[MAX_USUARIOS]

	// ===== Serviço de e-mail simulado =====
	inteiro total_emails = 0
	cadeia email_para[MAX_EMAILS]
	cadeia email_texto[MAX_EMAILS]

	// ===== Log de auditoria =====
	inteiro total_eventos = 0
	cadeia log_eventos[TAMANHO_LOG]

	funcao inicio()
	{
		inteiro opcao = -1

		escreva("=== Coelho Café · Contas ===\n")

		enquanto (opcao != 0)
		{
			escreva("\n1 Criar conta\n2 Confirmar e-mail\n3 Entrar\n4 Esqueci minha senha\n5 Redefinir senha com código\n6 Abrir caixa de entrada\n0 Sair\nOpção: ")
			opcao = ler_numero()

			escolha (opcao)
			{
				caso 1:
					cadastrar()
					pare
				caso 2:
					confirmar_email()
					pare
				caso 3:
					entrar()
					pare
				caso 4:
					pedir_recuperacao()
					pare
				caso 5:
					redefinir_senha()
					pare
				caso 6:
					abrir_caixa_de_entrada()
					pare
				caso 0:
					pare
				caso contrario:
					escreva("Opção inválida.\n")
			}
		}

		mostrar_log()
	}

	// ================= CASOS DE USO =================

	funcao cadastrar()
	{
		cadeia email, senha, confirmacao, erro

		escreva("E-mail: ")
		leia(email)
		email = tx.caixa_baixa(email)

		se (nao email_valido(email))
		{
			escreva("E-mail inválido.\n")
			retorne
		}
		se (buscar_usuario(email) != -1)
		{
			escreva("Este e-mail já tem conta. Use 'Entrar' ou 'Esqueci minha senha'.\n")
			registrar_evento(email, "CADASTRO RECUSADO: duplicado")
			retorne
		}
		se (total_usuarios == MAX_USUARIOS)
		{
			escreva("Limite de usuários atingido.\n")
			retorne
		}

		escreva("Senha: ")
		leia(senha)
		erro = validar_politica_senha(senha)
		se (erro != "")
		{
			escreva("Senha fraca: ", erro, "\n")
			retorne
		}

		escreva("Confirme a senha: ")
		leia(confirmacao)
		se (confirmacao != senha)
		{
			escreva("As senhas não são iguais.\n")
			retorne
		}

		inteiro i = total_usuarios
		total_usuarios++

		emails[i] = email
		definir_senha(i, senha)
		email_confirmado[i] = falso
		travado[i] = falso
		tentativas[i] = 0
		bloqueios[i] = 0
		bloqueado_ate[i] = 0

		registrar_evento(email, "CONTA CRIADA")
		enviar_codigo_confirmacao(i)
		escreva("Conta criada! Enviamos um código para ", email, ". Confirme pelo menu.\n")
	}

	funcao confirmar_email()
	{
		cadeia email, codigo

		escreva("E-mail: ")
		leia(email)
		email = tx.caixa_baixa(email)

		inteiro i = buscar_usuario(email)
		se (i == -1)
		{
			escreva("Código inválido.\n")   // não revela se o e-mail existe
			retorne
		}
		se (email_confirmado[i])
		{
			escreva("Este e-mail já está confirmado.\n")
			retorne
		}

		escreva("Código: ")
		leia(codigo)

		inteiro resultado = validar_codigo(codigo, hash_codigo_conf[i], expira_codigo_conf[i], erros_codigo_conf[i])

		se (resultado == CODIGO_OK)
		{
			email_confirmado[i] = verdadeiro
			expira_codigo_conf[i] = 0          // uso único
			registrar_evento(email, "E-MAIL CONFIRMADO")
			escreva("E-mail confirmado! Agora você já pode entrar.\n")
		}
		senao se (resultado == CODIGO_INCORRETO)
		{
			erros_codigo_conf[i]++
			registrar_evento(email, "CÓDIGO DE CONFIRMAÇÃO ERRADO")
			escreva("Código incorreto.\n")
		}
		senao
		{
			// inexistente, expirado ou esgotado: manda um novo
			registrar_evento(email, "CÓDIGO DE CONFIRMAÇÃO REENVIADO")
			enviar_codigo_confirmacao(i)
			escreva("Esse código não vale mais. Enviamos um novo.\n")
		}
	}

	funcao entrar()
	{
		cadeia email, senha

		escreva("E-mail: ")
		leia(email)
		email = tx.caixa_baixa(email)
		escreva("Senha: ")
		leia(senha)

		inteiro i = buscar_usuario(email)
		se (i == -1)
		{
			gerar_hash("sal-falso" + senha)   // gasta o mesmo tempo de quem existe
			registrar_evento(email, "LOGIN FALHOU: conta inexistente")
			escreva("E-mail ou senha inválidos.\n")
			retorne
		}
		se (travado[i])
		{
			registrar_evento(email, "LOGIN RECUSADO: conta travada")
			escreva("Conta travada por segurança. Use 'Esqueci minha senha' para desbloquear.\n")
			retorne
		}

		inteiro agora = u.tempo_decorrido()
		se (agora < bloqueado_ate[i])
		{
			inteiro faltam = (bloqueado_ate[i] - agora + 999) / 1000   // arredonda para cima
			registrar_evento(email, "LOGIN RECUSADO: bloqueado")
			escreva("Muitas tentativas. Tente de novo em ", faltam, " s.\n")   // numa API: HTTP 429
			retorne
		}

		se (gerar_hash(salts[i] + senha) == hashes_senha[i])
		{
			tentativas[i] = 0
			bloqueios[i] = 0
			se (nao email_confirmado[i])
			{
				registrar_evento(email, "LOGIN RECUSADO: e-mail não confirmado")
				escreva("Confirme seu e-mail antes de entrar.\n")
				retorne
			}
			registrar_evento(email, "LOGIN OK")
			escreva("Bem-vinda, ", email, "!\n")
		}
		senao
		{
			registrar_falha_login(i)
			escreva("E-mail ou senha inválidos.\n")
		}
	}

	funcao pedir_recuperacao()
	{
		cadeia email

		escreva("E-mail da conta: ")
		leia(email)
		email = tx.caixa_baixa(email)

		inteiro i = buscar_usuario(email)
		se (i != -1)
		{
			inteiro codigo = novo_codigo()
			hash_codigo_rec[i] = gerar_hash("" + codigo)
			expira_codigo_rec[i] = u.tempo_decorrido() + VALIDADE_CODIGO_MS
			erros_codigo_rec[i] = 0
			enviar_email(email, "Seu código para redefinir a senha é " + codigo + ". Vale 5 minutos. Se não foi você, ignore.")
			registrar_evento(email, "RECUPERAÇÃO PEDIDA")
		}
		senao
		{
			registrar_evento(email, "RECUPERAÇÃO PEDIDA: conta inexistente")
		}

		// mesma resposta nos dois casos
		escreva("Se existir uma conta com esse e-mail, enviamos um código.\n")
	}

	funcao redefinir_senha()
	{
		cadeia email, codigo, senha, confirmacao, erro

		escreva("E-mail: ")
		leia(email)
		email = tx.caixa_baixa(email)
		escreva("Código: ")
		leia(codigo)

		inteiro i = buscar_usuario(email)
		se (i == -1)
		{
			escreva("Código inválido ou expirado.\n")
			retorne
		}

		inteiro resultado = validar_codigo(codigo, hash_codigo_rec[i], expira_codigo_rec[i], erros_codigo_rec[i])
		se (resultado != CODIGO_OK)
		{
			se (resultado == CODIGO_INCORRETO)
			{
				erros_codigo_rec[i]++
			}
			registrar_evento(email, "REDEFINIÇÃO RECUSADA: código " + resultado)
			escreva("Código inválido ou expirado.\n")
			retorne
		}

		escreva("Nova senha: ")
		leia(senha)
		erro = validar_politica_senha(senha)
		se (erro != "")
		{
			escreva("Senha fraca: ", erro, "\n")
			retorne   // o código continua valendo para tentar de novo
		}
		escreva("Confirme a nova senha: ")
		leia(confirmacao)
		se (confirmacao != senha)
		{
			escreva("As senhas não são iguais.\n")
			retorne
		}

		definir_senha(i, senha)
		expira_codigo_rec[i] = 0        // uso único
		email_confirmado[i] = verdadeiro // provou que é dona do e-mail
		travado[i] = falso               // destrava a conta
		tentativas[i] = 0
		bloqueios[i] = 0
		bloqueado_ate[i] = 0

		registrar_evento(email, "SENHA REDEFINIDA")
		enviar_email(email, "Sua senha do Coelho Café foi alterada. Se não foi você, fale com a gente.")
		escreva("Senha alterada! Agora é só entrar.\n")
	}

	// ================= REGRAS DE NEGÓCIO =================

	funcao registrar_falha_login(inteiro i)
	{
		tentativas[i]++
		registrar_evento(emails[i], "LOGIN FALHOU " + tentativas[i] + "/" + MAX_TENTATIVAS)

		se (tentativas[i] == MAX_TENTATIVAS)
		{
			tentativas[i] = 0
			bloqueios[i]++

			se (bloqueios[i] == MAX_BLOQUEIOS)
			{
				travado[i] = verdadeiro
				registrar_evento(emails[i], "CONTA TRAVADA")
			}
			senao
			{
				inteiro segundos = BLOQUEIO_BASE_SEG * potencia_de_2(bloqueios[i] - 1)
				bloqueado_ate[i] = u.tempo_decorrido() + segundos * 1000
				registrar_evento(emails[i], "BLOQUEIO " + segundos + "s")
			}
		}
	}

	funcao inteiro validar_codigo(cadeia codigo, inteiro hash_salvo, inteiro expira, inteiro erros)
	{
		se (expira == 0)
		{
			retorne CODIGO_INEXISTENTE
		}
		se (u.tempo_decorrido() > expira)
		{
			retorne CODIGO_EXPIRADO
		}
		se (erros >= MAX_TENTATIVAS_CODIGO)
		{
			retorne CODIGO_ESGOTADO
		}
		se (gerar_hash(codigo) != hash_salvo)
		{
			retorne CODIGO_INCORRETO
		}
		retorne CODIGO_OK
	}

	// Devolve "" se a senha é boa, ou o motivo de ser fraca.
	funcao cadeia validar_politica_senha(cadeia senha)
	{
		se (tx.numero_caracteres(senha) < TAMANHO_MINIMO_SENHA)
		{
			retorne "use pelo menos " + TAMANHO_MINIMO_SENHA + " caracteres."
		}
		se (nao contem_algum(senha, MINUSCULAS))
		{
			retorne "falta uma letra minúscula."
		}
		se (nao contem_algum(senha, MAIUSCULAS))
		{
			retorne "falta uma letra maiúscula."
		}
		se (nao contem_algum(senha, DIGITOS))
		{
			retorne "falta um número."
		}
		se (nao contem_algum(senha, ESPECIAIS))
		{
			retorne "falta um símbolo (" + ESPECIAIS + ")."
		}
		retorne ""
	}

	funcao logico email_valido(cadeia email)
	{
		inteiro arroba = tx.posicao_texto("@", email, 0)

		se (arroba < 1)                                       // precisa de algo antes do @
		{
			retorne falso
		}
		se (tx.posicao_texto("@", email, arroba + 1) != -1)  // só um @
		{
			retorne falso
		}
		se (tx.posicao_texto(" ", email, 0) != -1)           // sem espaços
		{
			retorne falso
		}

		inteiro ponto = tx.posicao_texto(".", email, arroba + 2)   // um ponto depois do domínio
		retorne ponto != -1 e ponto < tx.numero_caracteres(email) - 1
	}

	// ================= INFRAESTRUTURA =================

	funcao inteiro buscar_usuario(cadeia email)
	{
		para (inteiro i = 0; i < total_usuarios; i++)
		{
			se (emails[i] == email)
			{
				retorne i
			}
		}
		retorne -1
	}

	funcao definir_senha(inteiro i, cadeia senha)
	{
		salts[i] = gerar_salt()
		hashes_senha[i] = gerar_hash(salts[i] + senha)
	}

	funcao enviar_codigo_confirmacao(inteiro i)
	{
		inteiro codigo = novo_codigo()

		hash_codigo_conf[i] = gerar_hash("" + codigo)   // guarda só o hash do código
		expira_codigo_conf[i] = u.tempo_decorrido() + VALIDADE_CODIGO_MS
		erros_codigo_conf[i] = 0
		enviar_email(emails[i], "Bem-vinda ao Coelho Café! Seu código de confirmação é " + codigo + ". Vale 5 minutos.")
	}

	funcao inteiro novo_codigo()
	{
		se (MODO_DEMO)
		{
			retorne 123456
		}
		retorne u.sorteia(100000, 999999)
	}

	funcao cadeia gerar_salt()
	{
		cadeia salt = ""
		inteiro tamanho_alfabeto = tx.numero_caracteres(ALFABETO)

		para (inteiro i = 0; i < TAMANHO_SALT; i++)
		{
			inteiro p = u.sorteia(0, tamanho_alfabeto - 1)
			salt = salt + tx.extrair_subtexto(ALFABETO, p, p + 1)
		}
		retorne salt
	}

	funcao inteiro gerar_hash(cadeia texto)
	{
		inteiro hash = 0
		inteiro tamanho = tx.numero_caracteres(texto)

		para (inteiro i = 0; i < tamanho; i++)
		{
			cadeia letra = tx.extrair_subtexto(texto, i, i + 1)
			inteiro codigo = tx.posicao_texto(letra, ALFABETO, 0) + 1

			hash = (hash * 31 + codigo) % MODULO_HASH
		}
		retorne hash
	}

	funcao logico contem_algum(cadeia texto, cadeia conjunto)
	{
		inteiro tamanho = tx.numero_caracteres(texto)

		para (inteiro i = 0; i < tamanho; i++)
		{
			se (tx.posicao_texto(tx.extrair_subtexto(texto, i, i + 1), conjunto, 0) != -1)
			{
				retorne verdadeiro
			}
		}
		retorne falso
	}

	funcao inteiro potencia_de_2(inteiro expoente)
	{
		inteiro resultado = 1

		para (inteiro i = 0; i < expoente; i++)
		{
			resultado = resultado * 2
		}
		retorne resultado
	}

	funcao inteiro ler_numero()
	{
		cadeia texto

		leia(texto)
		se (tp.cadeia_e_inteiro(texto, 10))
		{
			retorne tp.cadeia_para_inteiro(texto, 10)
		}
		retorne -1
	}

	funcao enviar_email(cadeia destinatario, cadeia texto)
	{
		se (total_emails < MAX_EMAILS)
		{
			email_para[total_emails] = destinatario
			email_texto[total_emails] = texto
			total_emails++
		}
	}

	funcao abrir_caixa_de_entrada()
	{
		cadeia email
		inteiro encontrados = 0

		escreva("Caixa de entrada de qual e-mail? ")
		leia(email)
		email = tx.caixa_baixa(email)

		para (inteiro i = 0; i < total_emails; i++)
		{
			se (email_para[i] == email)
			{
				escreva("  ✉ ", email_texto[i], "\n")
				encontrados++
			}
		}
		se (encontrados == 0)
		{
			escreva("  (vazia)\n")
		}
	}

	funcao registrar_evento(cadeia usuario, cadeia evento)
	{
		se (total_eventos < TAMANHO_LOG)
		{
			log_eventos[total_eventos] = "[" + u.tempo_decorrido() + " ms] " + usuario + " · " + evento
			total_eventos++
		}
	}

	funcao mostrar_log()
	{
		escreva("\n--- Log de auditoria ---\n")

		para (inteiro i = 0; i < total_eventos; i++)
		{
			escreva(log_eventos[i], "\n")
		}
	}
}
