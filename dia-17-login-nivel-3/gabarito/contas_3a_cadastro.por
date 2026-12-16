programa
{
	// Dia 17 · Login, Nível 3 · Parte 3A · Cadastro
	// Este arquivo tem: cadastro.
	// GABARITO: só abra depois de tentar no caderno!

	inclua biblioteca Texto --> tx
	inclua biblioteca Util --> u
	inclua biblioteca Tipos --> tp

	// ===== Configuração =====
	const inteiro MAX_USUARIOS = 20
	const inteiro TAMANHO_LOG = 200
	const inteiro TAMANHO_MINIMO_SENHA = 8
	const inteiro TAMANHO_SALT = 8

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
			escreva("\n1 Criar conta\n0 Sair\nOpção: ")
			opcao = lerNumero()

			escolha (opcao)
			{
				caso 1:
					cadastrar()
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
			escreva("Este e-mail já tem conta.\n")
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

		registrarEvento(email, "CONTA CRIADA")
		escreva("Conta criada para ", email, "!\n")
	}

	// ================= REGRAS DE NEGÓCIO =================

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
