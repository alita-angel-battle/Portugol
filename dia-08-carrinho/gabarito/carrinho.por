programa
{
	// Dia 08 · Carrinho: quantidades e total
	// GABARITO: só abra depois de tentar no caderno!

	const inteiro TOTAL_PRODUTOS = 3

	// Função responsável por ler as quantidades, validar e calcular o total do carrinho.
	funcao inicio()
	{
		cadeia nomes[TOTAL_PRODUTOS] = {"Torta salgada", "Bolo de chocolate (pedaço)", "Cookie"}
		real precos[TOTAL_PRODUTOS] = {15.0, 12.0, 12.0}
		inteiro quantidades[TOTAL_PRODUTOS]

		inteiro totalItens = 0
		real total = 0.0
		real subtotal

		escreva("=== Seu carrinho ===\n")

		para (inteiro i = 0; i < TOTAL_PRODUTOS; i++)
		{
			faca
			{
				escreva("Quantos de ", nomes[i], " (R$ ", precos[i], ")? ")
				leia(quantidades[i])

				se (quantidades[i] < 0)
				{
					escreva("Quantidade inválida.\n")
				}
			}
			enquanto (quantidades[i] < 0)
		}

		escreva("\n")
		para (inteiro i = 0; i < TOTAL_PRODUTOS; i++)
		{
			se (quantidades[i] > 0)
			{
				subtotal = quantidades[i] * precos[i]   // o total é calculado, nunca digitado
				escreva(quantidades[i], "x ", nomes[i], ": R$ ", subtotal, "\n")
				totalItens = totalItens + quantidades[i]
				total = total + subtotal
			}
		}

		se (totalItens == 0)
		{
			escreva("Seu carrinho está vazio.\n")
		}
		senao
		{
			escreva(totalItens, " itens · Total: R$ ", total, "\n")
		}
	}
}
