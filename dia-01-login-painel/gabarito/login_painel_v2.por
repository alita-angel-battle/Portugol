programa
{
	// Dia 01 · Nível 2 · Login do Painel da dona, como num sistema de verdade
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
	cadeia log_eventos[TAMANHO_LOG]
	inteiro total_eventos = 0

	funcao inicio()
	{
		inteiro tentativas = 0
		inteiro bloqueios = 0
		logico autenticado = falso
		logico travado = falso
		cadeia usuario, senha

		escreva("=== Painel da dona · Coelho Café ===\n")

		enquanto (nao autenticado e nao travado)
		{
			escreva("\nUsuário: ")
			leia(usuario)
			escreva("Senha: ")
			leia(senha)

			se (autenticar(usuario, senha))
			{
				autenticado = verdadeiro
				registrar_evento(usuario, "SUCESSO")
			}
			senao
			{
				tentativas++
				registrar_evento(usuario, "FALHA " + tentativas + "/" + MAX_TENTATIVAS)
				escreva("Usuário ou senha inválidos.\n")

				se (tentativas == MAX_TENTATIVAS)
				{
					bloqueios++
					tentativas = 0

					se (bloqueios == MAX_BLOQUEIOS)
					{
						travado = verdadeiro
						registrar_evento(usuario, "CONTA TRAVADA")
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

		mostrar_log()
	}

	// Usuário e senha conferem? Compara HASHES, nunca a senha em texto.
	funcao logico autenticar(cadeia usuario, cadeia senha)
	{
		inteiro hash_digitado = gerar_hash(senha)   // calcula sempre, mesmo com usuário errado

		retorne usuario == USUARIO_DONA e hash_digitado == HASH_SENHA_DONA
	}

	// hash = (hash * 31 + código da letra) % MODULO_HASH, letra por letra
	funcao inteiro gerar_hash(cadeia texto)
	{
		inteiro hash = 0
		inteiro tamanho = tx.numero_caracteres(texto)

		para (inteiro i = 0; i < tamanho; i++)
		{
			cadeia letra = tx.extrair_subtexto(texto, i, i + 1)
			inteiro codigo = tx.posicao_texto(letra, ALFABETO, 0) + 1   // letra fora do alfabeto vale 0

			hash = (hash * 31 + codigo) % MODULO_HASH
		}

		retorne hash
	}

	// O sistema "dorme": 5 s, 10 s, 20 s... (backoff exponencial)
	funcao bloquear(cadeia usuario, inteiro numero_bloqueio)
	{
		inteiro segundos = BLOQUEIO_BASE_SEG * potencia_de_2(numero_bloqueio - 1)

		registrar_evento(usuario, "BLOQUEIO " + segundos + "s")
		escreva("Muitas tentativas. Aguarde ", segundos, " segundos.\n")

		para (inteiro restante = segundos; restante > 0; restante--)
		{
			escreva(restante, "... ")
			u.aguarde(1000)   // em Java: Thread.sleep(1000)
		}

		escreva("\nPode tentar de novo.\n")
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

	funcao registrar_evento(cadeia usuario, cadeia evento)
	{
		se (total_eventos < TAMANHO_LOG)   // protege o vetor contra estouro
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
