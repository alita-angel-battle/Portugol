programa
{
	// Dia 11 · Login do Painel da dona, Nível 2: como num sistema de verdade
	// GABARITO: só abra depois de tentar no caderno!

	inclua biblioteca Texto --> tx
	inclua biblioteca Util --> u

	// ===== Configuração (em Java: private static final) =====
	const cadeia USUARIO_DONA = "dona"
	const inteiro HASH_SENHA_DONA = 427201      // hash de "123*abc" (gerado com gerar_hash.por)
	const inteiro MAX_TENTATIVAS = 3            // tentativas antes de cada bloqueio
	const inteiro MAX_BLOQUEIOS = 3             // no 3º estouro a conta trava de vez
	const inteiro BLOQUEIO_BASE_SEG = 5         // 1º bloqueio: 5 s, 2º: 10 s, 3º: 20 s...
	const inteiro TAMANHO_LOG = 50

	// ===== Hash (versão de estudo do String.hashCode() do Java) =====
	const cadeia ALFABETO = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%&*()-_=+.,;:?/"
	const inteiro MODULO_HASH = 1000003

	// ===== Log de auditoria (em Java: um List<String> ou um Logger) =====
	cadeia logEventos[TAMANHO_LOG]
	inteiro totalEventos = 0

	// Função responsável pelo fluxo principal: pede usuário e senha até entrar ou travar.
	funcao inicio()
	{
		inteiro tentativas = 0
		inteiro bloqueios = 0
		logico autenticado = falso
		logico travado = falso
		cadeia usuario, senha

		escreva("=== Painel da dona · Coelho Café ===\n")

		enquanto ((nao autenticado) e (nao travado))
		{
			escreva("\nUsuário: ")
			leia(usuario)
			escreva("Senha: ")
			leia(senha)

			se (autenticar(usuario, senha))
			{
				autenticado = verdadeiro
				registrarEvento(usuario, "SUCESSO")
			}
			senao
			{
				tentativas++
				registrarEvento(usuario, "FALHA " + tentativas + "/" + MAX_TENTATIVAS)
				escreva("Usuário ou senha inválidos.\n")

				se (tentativas == MAX_TENTATIVAS)
				{
					bloqueios++
					tentativas = 0

					se (bloqueios == MAX_BLOQUEIOS)
					{
						travado = verdadeiro
						registrarEvento(usuario, "CONTA TRAVADA")
					}
					senao
					{
						bloquear(usuario, bloqueios)
					}
				}
			}
		}

		se (autenticado)
		{
			escreva("\nBem-vinda ao Painel da dona!\n")
		}
		senao
		{
			escreva("\nAcesso travado por segurança. Peça o desbloqueio ao suporte.\n")
		}

		mostrarLog()
	}

	// Função responsável por dizer se usuário e senha conferem.
	// Compara HASHES, nunca a senha em texto.
	funcao logico autenticar(cadeia usuario, cadeia senha)
	{
		inteiro hashDigitado = gerarHash(senha)   // calcula sempre, mesmo com usuário errado

		retorne (usuario == USUARIO_DONA) e (hashDigitado == HASH_SENHA_DONA)
	}

	// Função responsável por gerar o hash de um texto:
	// hash = (hash * 31 + código da letra) % MODULO_HASH, letra por letra.
	funcao inteiro gerarHash(cadeia texto)
	{
		inteiro hash = 0
		inteiro tamanho = tx.numero_caracteres(texto)
		inteiro tamanhoAlfabeto = tx.numero_caracteres(ALFABETO)

		para (inteiro i = 0; i < tamanho; i++)
		{
			cadeia letra = tx.extrair_subtexto(texto, i, i + 1)
			inteiro codigo = tx.posicao_texto(letra, ALFABETO, 0) + 1

			se (codigo == 0)   // letra fora do alfabeto (espaço, acento...) também precisa mudar o hash
			{
				codigo = tamanhoAlfabeto + 1
			}

			hash = (hash * 31 + codigo) % MODULO_HASH
		}

		retorne hash
	}

	// Procedimento responsável pelo bloqueio: o sistema "dorme" 5 s, 10 s, 20 s... (backoff exponencial).
	funcao bloquear(cadeia usuario, inteiro numeroBloqueio)
	{
		inteiro segundos = BLOQUEIO_BASE_SEG * potenciaDe2(numeroBloqueio - 1)

		registrarEvento(usuario, "BLOQUEIO " + segundos + "s")
		escreva("Muitas tentativas. Aguarde ", segundos, " segundos.\n")

		para (inteiro restante = segundos; restante > 0; restante--)
		{
			escreva(restante, "... ")
			u.aguarde(1000)   // em Java: Thread.sleep(1000)
		}

		escreva("\nPode tentar de novo.\n")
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
