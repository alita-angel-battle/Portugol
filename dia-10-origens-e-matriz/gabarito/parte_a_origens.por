programa
{
	// Dia 10 · Parte A · De onde vieram os membros
	// GABARITO: só abra depois de tentar no caderno!

	const inteiro TOTAL_ORIGENS = 5

	// Função responsável por contar os membros por origem e achar a mais comum.
	funcao inicio()
	{
		cadeia origens[TOTAL_ORIGENS] = {"Feira", "Senai", "Instagram", "Indicação", "Outro"}
		inteiro contagem[TOTAL_ORIGENS]
		inteiro codigo
		inteiro total = 0
		inteiro posMaior = 0

		para (inteiro i = 0; i < TOTAL_ORIGENS; i++)
		{
			contagem[i] = 0
		}

		escreva("=== De onde vieram ===\n")
		escreva("1 Feira, 2 Senai, 3 Instagram, 4 Indicação, 5 Outro, 0 encerra\n")

		faca
		{
			escreva("Origem: ")
			leia(codigo)

			se ((codigo >= 1) e (codigo <= TOTAL_ORIGENS))
			{
				contagem[codigo - 1]++   // o código 1 fica na posição 0
				total++
			}
			senao se (codigo != 0)
			{
				escreva("Origem inválida.\n")
			}
		}
		enquanto (codigo != 0)

		se (total == 0)
		{
			escreva("Nenhum membro ainda.\n")
		}
		senao
		{
			escreva("\n")
			para (inteiro i = 0; i < TOTAL_ORIGENS; i++)
			{
				escreva(origens[i], ": ", contagem[i], "\n")

				se (contagem[i] > contagem[posMaior])   // no empate vale a primeira
				{
					posMaior = i
				}
			}
			escreva("Total: ", total, "\n")
			escreva("Mais comum: ", origens[posMaior], "\n")
		}
	}
}
