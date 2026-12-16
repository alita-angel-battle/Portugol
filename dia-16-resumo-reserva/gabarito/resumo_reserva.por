programa
{
	// Dia 16 · Resumo e código da reserva (mensagem pronta pro WhatsApp)
	// GABARITO: só abra depois de tentar no caderno!

	inclua biblioteca Util --> u
	inclua biblioteca Texto --> tx

	const logico MODO_TESTE = verdadeiro   // verdadeiro: código previsível (1001, 1002...)
	const inteiro TOTAL_PRODUTOS = 3
	const inteiro MAX_RESERVAS = 50
	const cadeia RETIRADA = "Feira de Santo Antônio, quarta"

	cadeia nomes[TOTAL_PRODUTOS] = {"Torta salgada", "Bolo de chocolate, pedaço", "Cookie"}
	inteiro precos[TOTAL_PRODUTOS] = {15, 12, 12}   // inteiro, para sair "R$ 30" como no site

	// Códigos já usados (simula a tabela de reservas)
	inteiro codigos[MAX_RESERVAS]
	inteiro totalReservas = 0

	// Função responsável por ler o pedido, validar e escrever a mensagem pronta.
	funcao inicio()
	{
		inteiro quantidades[TOTAL_PRODUTOS]
		cadeia nome
		inteiro codigo

		escreva("=== Reserva ===\n")
		para (inteiro i = 0; i < TOTAL_PRODUTOS; i++)
		{
			escreva("Quantidade de ", nomes[i], ": ")
			leia(quantidades[i])
			se (quantidades[i] < 0)
			{
				quantidades[i] = 0
			}
		}
		escreva("Seu nome: ")
		leia(nome)

		se ((calcularTotal(quantidades) == 0) ou (tx.numero_caracteres(nome) == 0))
		{
			escreva("Faltou o pedido ou o nome.\n")
		}
		senao
		{
			codigo = gerarCodigo()
			codigos[totalReservas] = codigo
			totalReservas++
			escreva("\n", montarMensagem(quantidades, nome, codigo))
		}
	}

	// Função responsável por gerar um código de 4 dígitos que ainda não existe.
	funcao inteiro gerarCodigo()
	{
		inteiro codigo

		se (MODO_TESTE)
		{
			retorne 1001 + totalReservas
		}
		faca
		{
			codigo = u.sorteia(1000, 9999)
		}
		enquanto (codigoExiste(codigo))
		retorne codigo
	}

	// Função responsável por dizer se o código já foi usado em outra reserva.
	funcao logico codigoExiste(inteiro codigo)
	{
		para (inteiro i = 0; i < totalReservas; i++)
		{
			se (codigos[i] == codigo)
			{
				retorne verdadeiro
			}
		}
		retorne falso
	}

	// Função responsável por somar o total do pedido em reais.
	funcao inteiro calcularTotal(inteiro quantidades[])
	{
		inteiro total = 0

		para (inteiro i = 0; i < TOTAL_PRODUTOS; i++)
		{
			total = total + quantidades[i] * precos[i]
		}
		retorne total
	}

	// Função responsável por montar uma linha por produto pedido (pula quantidade 0).
	funcao cadeia montarItens(inteiro quantidades[])
	{
		cadeia texto = ""

		para (inteiro i = 0; i < TOTAL_PRODUTOS; i++)
		{
			se (quantidades[i] > 0)
			{
				texto = texto + "• " + quantidades[i] + "× " + nomes[i] + " (R$ " + (quantidades[i] * precos[i]) + ")\n"
			}
		}
		retorne texto
	}

	// Função responsável por devolver a mensagem inteira; quem escreve na tela é inicio.
	funcao cadeia montarMensagem(inteiro quantidades[], cadeia nome, inteiro codigo)
	{
		cadeia mensagem = "Oi! Vim pelo site e quero reservar:\n"

		mensagem = mensagem + montarItens(quantidades)
		mensagem = mensagem + "Total: R$ " + calcularTotal(quantidades) + "\n"
		mensagem = mensagem + "Retirada: " + RETIRADA + "\n"
		mensagem = mensagem + "Nome: " + nome + "\n"
		mensagem = mensagem + "Reserva nº " + codigo + "\n"
		retorne mensagem
	}
}
