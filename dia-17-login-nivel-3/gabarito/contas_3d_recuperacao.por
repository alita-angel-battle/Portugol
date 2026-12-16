programa
{
	// Dia 17 · Login, Nível 3 · Parte 3D · Recuperação de senha
	// Este arquivo tem: cadastro, confirmação por e-mail, login com bloqueio, recuperação de senha.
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

	// ===== Conjuntos de caracteres e hash =====
	const cadeia MINUSCULAS = "abcdefghijklmnopqrstuvwxyz"
	const cadeia MAIUSCULAS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
	const cadeia DIGITOS = "0123456789"
	const cadeia ESPECIAIS = "!@#$%&*()-_=+.,;:?/"
	const cadeia ALFABETO = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%&*()-_=+.,;:?/"
	const inteiro MODULO_HASH = 1000003

	// ===== Tabela "usuarios" (vetores paralelos: a posição i de cada vetor é o usuário i) =====
	inteiro totalUsuarios = 0
	cadeia emails[MAX_USUARIOS]
	cadeia salts[MAX_USUARIOS]
	inteiro hashesSenha[MAX_USUARIOS]
	logico emailConfirmado[MAX_USUARIOS]
	inteiro tentativas[MAX_USUARIOS]
	inteiro bloqueios[MAX_USUARIOS]
	inteiro bloqueadoAte[MAX_USUARIOS]          // em ms; 0 = sem bloqueio
	logico travado[MAX_USUARIOS]

	// ===== Tabela "codigos" (um de confirmação e um de recuperação por usuário) =====
	inteiro hashCodigoConf[MAX_USUARIOS]
	inteiro expiraCodigoConf[MAX_USUARIOS]      // 0 = nenhum código ativo
	inteiro errosCodigoConf[MAX_USUARIOS]
	inteiro hashCodigoRec[MAX_USUARIOS]
	inteiro expiraCodigoRec[MAX_USUARIOS]
	inteiro errosCodigoRec[MAX_USUARIOS]

	// ===== Serviço de e-mail simulado =====
	inteiro totalEmails = 0
	cadeia emailPara[MAX_EMAILS]
	cadeia emailTexto[MAX_EMAILS]

	// ===== Log de auditoria =====
	inteiro totalEventos = 0
	cadeia logEventos[TAMANHO_LOG]

	// Função responsável pelo menu principal: repete até a pessoa escolher 0.
	funcao inicio()
	{
		inteiro opcao = -1

		escreva("=== Coelho Café · Contas ===\n")

		enquanto (opcao != 0)
		{
			escreva("\n1 Criar conta\n2 Confirmar e-mail\n3 Entrar\n4 Esqueci minha senha\n5 Redefinir senha com código\n6 Abrir caixa de entrada\n0 Sair\nOpção: ")
			opcao = lerNumero()

			escolha (opcao)
			{
				caso 1:
					cadastrar()
					pare
				caso 2:
					confirmarEmail()
					pare
				caso 3:
					entrar()
					pare
				caso 4:
					pedirRecuperacao()
					pare
				caso 5:
					redefinirSenha()
					pare
				caso 6:
					abrirCaixaDeEntrada()
					pare
				caso 0:
					pare
				caso contrario:
					escreva("Opção inválida.\n")
			}
		}

		mostrarLog()
	}

	// ================= CASOS DE USO =================

	// Procedimento responsável por criar uma conta nova.
	funcao cadastrar()
	{
		cadeia email, senha, confirmacao, erro

		escreva("E-mail: ")
		leia(email)
		email = tx.caixa_baixa(email)

		se (nao emailValido(email))
		{
			escreva("E-mail inválido.\n")
			retorne
		}
		se (buscarUsuario(email) != -1)
		{
			escreva("Este e-mail já tem conta. Use 'Entrar' ou 'Esqueci minha senha'.\n")
			registrarEvento(email, "CADASTRO RECUSADO: duplicado")
			retorne
		}
		se (totalUsuarios == MAX_USUARIOS)
		{
			escreva("Limite de usuários atingido.\n")
			retorne
		}

		escreva("Senha: ")
		leia(senha)
		erro = validarPoliticaSenha(senha)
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

		inteiro i = totalUsuarios
		totalUsuarios++

		emails[i] = email
		definirSenha(i, senha)
		emailConfirmado[i] = falso
		travado[i] = falso
		tentativas[i] = 0
		bloqueios[i] = 0
		bloqueadoAte[i] = 0

		registrarEvento(email, "CONTA CRIADA")
		enviarCodigoConfirmacao(i)
		escreva("Conta criada! Enviamos um código para ", email, ". Confirme pelo menu.\n")
	}

	// Procedimento responsável por confirmar o e-mail com o código recebido.
	funcao confirmarEmail()
	{
		cadeia email, codigo

		escreva("E-mail: ")
		leia(email)
		email = tx.caixa_baixa(email)

		inteiro i = buscarUsuario(email)
		se (i == -1)
		{
			escreva("Código inválido.\n")   // não revela que o e-mail não existe
			retorne
		}
		se (emailConfirmado[i])
		{
			// atenção: esta mensagem revela que a conta existe (veja as perguntas da API)
			escreva("Este e-mail já está confirmado.\n")
			retorne
		}

		escreva("Código: ")
		leia(codigo)

		inteiro resultado = validarCodigo(codigo, hashCodigoConf[i], expiraCodigoConf[i], errosCodigoConf[i])

		se (resultado == CODIGO_OK)
		{
			emailConfirmado[i] = verdadeiro
			expiraCodigoConf[i] = 0          // uso único
			registrarEvento(email, "E-MAIL CONFIRMADO")
			escreva("E-mail confirmado! Agora você já pode entrar.\n")
		}
		senao se (resultado == CODIGO_INCORRETO)
		{
			errosCodigoConf[i]++
			registrarEvento(email, "CÓDIGO DE CONFIRMAÇÃO ERRADO")
			escreva("Código incorreto.\n")
		}
		senao
		{
			// inexistente, expirado ou esgotado: manda um novo
			registrarEvento(email, "CÓDIGO DE CONFIRMAÇÃO REENVIADO")
			enviarCodigoConfirmacao(i)
			escreva("Esse código não vale mais. Enviamos um novo.\n")
		}
	}

	// Procedimento responsável pelo login, com bloqueio por tentativas erradas.
	funcao entrar()
	{
		cadeia email, senha

		escreva("E-mail: ")
		leia(email)
		email = tx.caixa_baixa(email)
		escreva("Senha: ")
		leia(senha)

		inteiro i = buscarUsuario(email)
		se (i == -1)
		{
			gerarHash("sal-falso" + senha)   // gasta o mesmo tempo de quem existe
			registrarEvento(email, "LOGIN FALHOU: conta inexistente")
			escreva("E-mail ou senha inválidos.\n")
			retorne
		}
		se (travado[i])
		{
			registrarEvento(email, "LOGIN RECUSADO: conta travada")
			escreva("Conta travada por segurança. Use 'Esqueci minha senha' para desbloquear.\n")
			retorne
		}

		inteiro agora = u.tempo_decorrido()
		se (agora < bloqueadoAte[i])
		{
			inteiro faltam = (bloqueadoAte[i] - agora + 999) / 1000   // arredonda para cima
			registrarEvento(email, "LOGIN RECUSADO: bloqueado")
			escreva("Muitas tentativas. Tente de novo em ", faltam, " s.\n")   // numa API: HTTP 429
			retorne
		}

		se (gerarHash(salts[i] + senha) == hashesSenha[i])
		{
			tentativas[i] = 0
			bloqueios[i] = 0
			se (nao emailConfirmado[i])
			{
				registrarEvento(email, "LOGIN RECUSADO: e-mail não confirmado")
				escreva("Confirme seu e-mail antes de entrar.\n")
				retorne
			}
			registrarEvento(email, "LOGIN OK")
			escreva("Bem-vinda, ", email, "!\n")
		}
		senao
		{
			registrarFalhaLogin(i)
			escreva("E-mail ou senha inválidos.\n")
		}
	}

	// Procedimento responsável por enviar o código de recuperação de senha.
	funcao pedirRecuperacao()
	{
		cadeia email

		escreva("E-mail da conta: ")
		leia(email)
		email = tx.caixa_baixa(email)

		inteiro i = buscarUsuario(email)
		se (i != -1)
		{
			inteiro codigo = novoCodigo()
			hashCodigoRec[i] = gerarHash("" + codigo)
			expiraCodigoRec[i] = u.tempo_decorrido() + VALIDADE_CODIGO_MS
			errosCodigoRec[i] = 0
			enviarEmail(email, "Seu código para redefinir a senha é " + codigo + ". Vale " + minutosValidade() + " minutos. Se não foi você, ignore.")
			registrarEvento(email, "RECUPERAÇÃO PEDIDA")
		}
		senao
		{
			registrarEvento(email, "RECUPERAÇÃO PEDIDA: conta inexistente")
		}

		// mesma resposta nos dois casos
		escreva("Se existir uma conta com esse e-mail, enviamos um código.\n")
	}

	// Procedimento responsável por trocar a senha usando o código de recuperação.
	funcao redefinirSenha()
	{
		cadeia email, codigo, senha, confirmacao, erro

		escreva("E-mail: ")
		leia(email)
		email = tx.caixa_baixa(email)
		escreva("Código: ")
		leia(codigo)

		inteiro i = buscarUsuario(email)
		se (i == -1)
		{
			escreva("Código inválido ou expirado.\n")
			retorne
		}

		inteiro resultado = validarCodigo(codigo, hashCodigoRec[i], expiraCodigoRec[i], errosCodigoRec[i])
		se (resultado != CODIGO_OK)
		{
			se (resultado == CODIGO_INCORRETO)
			{
				errosCodigoRec[i]++
			}
			registrarEvento(email, "REDEFINIÇÃO RECUSADA: código " + resultado)
			escreva("Código inválido ou expirado.\n")
			retorne
		}

		escreva("Nova senha: ")
		leia(senha)
		erro = validarPoliticaSenha(senha)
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

		definirSenha(i, senha)
		expiraCodigoRec[i] = 0         // uso único
		emailConfirmado[i] = verdadeiro // provou que é dona do e-mail
		travado[i] = falso              // destrava a conta
		tentativas[i] = 0
		bloqueios[i] = 0
		bloqueadoAte[i] = 0

		registrarEvento(email, "SENHA REDEFINIDA")
		enviarEmail(email, "Sua senha do Coelho Café foi alterada. Se não foi você, fale com a gente.")
		escreva("Senha alterada! Agora é só entrar.\n")
	}

	// ================= REGRAS DE NEGÓCIO =================

	// Procedimento responsável por contar um erro de senha e aplicar bloqueio ou trava.
	funcao registrarFalhaLogin(inteiro i)
	{
		tentativas[i]++
		registrarEvento(emails[i], "LOGIN FALHOU " + tentativas[i] + "/" + MAX_TENTATIVAS)

		se (tentativas[i] == MAX_TENTATIVAS)
		{
			tentativas[i] = 0
			bloqueios[i]++

			se (bloqueios[i] == MAX_BLOQUEIOS)
			{
				travado[i] = verdadeiro
				registrarEvento(emails[i], "CONTA TRAVADA")
			}
			senao
			{
				inteiro segundos = BLOQUEIO_BASE_SEG * potenciaDe2(bloqueios[i] - 1)
				bloqueadoAte[i] = u.tempo_decorrido() + segundos * 1000
				registrarEvento(emails[i], "BLOQUEIO " + segundos + "s")
			}
		}
	}

	// Função responsável por dizer se um código vale: devolve uma das constantes CODIGO_*.
	funcao inteiro validarCodigo(cadeia codigo, inteiro hashSalvo, inteiro expira, inteiro erros)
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
		se (gerarHash(codigo) != hashSalvo)
		{
			retorne CODIGO_INCORRETO
		}
		retorne CODIGO_OK
	}

	// Função responsável pela política de senha: devolve "" se a senha é boa, ou o motivo de ser fraca.
	funcao cadeia validarPoliticaSenha(cadeia senha)
	{
		se (tx.numero_caracteres(senha) < TAMANHO_MINIMO_SENHA)
		{
			retorne "use pelo menos " + TAMANHO_MINIMO_SENHA + " caracteres."
		}
		se (nao contemAlgum(senha, MINUSCULAS))
		{
			retorne "falta uma letra minúscula."
		}
		se (nao contemAlgum(senha, MAIUSCULAS))
		{
			retorne "falta uma letra maiúscula."
		}
		se (nao contemAlgum(senha, DIGITOS))
		{
			retorne "falta um número."
		}
		se (nao contemAlgum(senha, ESPECIAIS))
		{
			retorne "falta um símbolo (" + ESPECIAIS + ")."
		}
		retorne ""
	}

	// Função responsável por conferir o formato do e-mail.
	funcao logico emailValido(cadeia email)
	{
		inteiro arroba = tx.posicao_texto("@", email, 0)
		inteiro tamanho = tx.numero_caracteres(email)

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
		se (tx.extrair_subtexto(email, tamanho - 1, tamanho) == ".")   // não pode terminar em ponto
		{
			retorne falso
		}

		inteiro ponto = tx.posicao_texto(".", email, arroba + 2)   // um ponto no domínio, depois de pelo menos 1 letra
		retorne (ponto != -1)
	}

	// ================= INFRAESTRUTURA =================

	// Função responsável por achar a posição do usuário pelo e-mail (-1 = não existe).
	funcao inteiro buscarUsuario(cadeia email)
	{
		para (inteiro i = 0; i < totalUsuarios; i++)
		{
			se (emails[i] == email)
			{
				retorne i
			}
		}
		retorne -1
	}

	// Procedimento responsável por guardar a senha do usuário i: salt novo + hash.
	funcao definirSenha(inteiro i, cadeia senha)
	{
		salts[i] = gerarSalt()
		hashesSenha[i] = gerarHash(salts[i] + senha)
	}

	// Procedimento responsável por criar e enviar o código de confirmação do usuário i.
	funcao enviarCodigoConfirmacao(inteiro i)
	{
		inteiro codigo = novoCodigo()

		hashCodigoConf[i] = gerarHash("" + codigo)   // guarda só o hash do código
		expiraCodigoConf[i] = u.tempo_decorrido() + VALIDADE_CODIGO_MS
		errosCodigoConf[i] = 0
		enviarEmail(emails[i], "Bem-vinda ao Coelho Café! Seu código de confirmação é " + codigo + ". Vale " + minutosValidade() + " minutos.")
	}

	// Função responsável por converter a validade do código de ms para minutos.
	funcao inteiro minutosValidade()
	{
		retorne VALIDADE_CODIGO_MS / 60000
	}

	// Função responsável por sortear um código de 6 dígitos (ou 123456 no modo demo).
	funcao inteiro novoCodigo()
	{
		se (MODO_DEMO)
		{
			retorne 123456
		}
		retorne u.sorteia(100000, 999999)
	}

	// Função responsável por sortear um salt com TAMANHO_SALT caracteres do alfabeto.
	funcao cadeia gerarSalt()
	{
		cadeia salt = ""
		inteiro tamanhoAlfabeto = tx.numero_caracteres(ALFABETO)

		para (inteiro i = 0; i < TAMANHO_SALT; i++)
		{
			inteiro p = u.sorteia(0, tamanhoAlfabeto - 1)
			salt = salt + tx.extrair_subtexto(ALFABETO, p, p + 1)
		}
		retorne salt
	}

	// Função responsável por gerar o hash de um texto (o mesmo do Nível 2).
	funcao inteiro gerarHash(cadeia texto)
	{
		inteiro hash = 0
		inteiro tamanho = tx.numero_caracteres(texto)
		inteiro tamanhoAlfabeto = tx.numero_caracteres(ALFABETO)

		para (inteiro i = 0; i < tamanho; i++)
		{
			cadeia letra = tx.extrair_subtexto(texto, i, i + 1)
			inteiro codigo = tx.posicao_texto(letra, ALFABETO, 0) + 1

			se (codigo == 0)   // letra fora do alfabeto também precisa mudar o hash
			{
				codigo = tamanhoAlfabeto + 1
			}

			hash = (hash * 31 + codigo) % MODULO_HASH
		}
		retorne hash
	}

	// Função responsável por dizer se o texto tem pelo menos um caractere do conjunto.
	funcao logico contemAlgum(cadeia texto, cadeia conjunto)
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

	// Função responsável por calcular 2 elevado ao expoente.
	funcao inteiro potenciaDe2(inteiro expoente)
	{
		inteiro resultado = 1

		para (inteiro i = 0; i < expoente; i++)
		{
			resultado = resultado * 2
		}
		retorne resultado
	}

	// Função responsável por ler a opção do menu sem quebrar quando a pessoa digita letras (-1 = inválida).
	funcao inteiro lerNumero()
	{
		cadeia texto

		leia(texto)
		se (tp.cadeia_e_inteiro(texto, 10))
		{
			retorne tp.cadeia_para_inteiro(texto, 10)
		}
		retorne -1
	}

	// Procedimento responsável por "enviar" um e-mail: guarda na caixa de saída simulada.
	funcao enviarEmail(cadeia destinatario, cadeia texto)
	{
		se (totalEmails < MAX_EMAILS)
		{
			emailPara[totalEmails] = destinatario
			emailTexto[totalEmails] = texto
			totalEmails++
		}
	}

	// Procedimento responsável por mostrar os e-mails recebidos por um endereço.
	funcao abrirCaixaDeEntrada()
	{
		cadeia email
		inteiro encontrados = 0

		escreva("Caixa de entrada de qual e-mail? ")
		leia(email)
		email = tx.caixa_baixa(email)

		para (inteiro i = 0; i < totalEmails; i++)
		{
			se (emailPara[i] == email)
			{
				escreva("  ✉ ", emailTexto[i], "\n")
				encontrados++
			}
		}
		se (encontrados == 0)
		{
			escreva("  (vazia)\n")
		}
	}

	// Procedimento responsável por guardar um evento no log, sem estourar o vetor.
	funcao registrarEvento(cadeia usuario, cadeia evento)
	{
		se (totalEventos < TAMANHO_LOG)
		{
			logEventos[totalEventos] = "[" + u.tempo_decorrido() + " ms] " + usuario + " · " + evento
			totalEventos++
		}
	}

	// Procedimento responsável por mostrar o log de auditoria.
	funcao mostrarLog()
	{
		escreva("\n--- Log de auditoria ---\n")

		para (inteiro i = 0; i < totalEventos; i++)
		{
			escreva(logEventos[i], "\n")
		}
	}
}
