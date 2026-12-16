programa
{
	// Dia 07 · Cardápio com vetores paralelos
	// GABARITO: só abra depois de tentar no caderno!

	const inteiro TOTAL_PRODUTOS = 4

	// Função responsável por listar o cardápio e resumir os produtos à venda.
	funcao inicio()
	{
		// vetores paralelos: a posição i de cada vetor é o mesmo produto
		cadeia nomes[TOTAL_PRODUTOS] = {"Torta salgada", "Bolo de chocolate (pedaço)", "Cookie", "Bolo de paçoca"}
		real precos[TOTAL_PRODUTOS] = {15.0, 12.0, 12.0, 0.0}
		logico ativos[TOTAL_PRODUTOS] = {verdadeiro, verdadeiro, verdadeiro, falso}

		inteiro totalAtivos = 0
		real soma = 0.0
		inteiro posMaior = -1
		inteiro posMenor = -1

		escreva("=== Cardápio do Coelho Café ===\n")

		para (inteiro i = 0; i < TOTAL_PRODUTOS; i++)
		{
			se (ativos[i])
			{
				escreva(i + 1, " ", nomes[i], " · R$ ", precos[i], "\n")
				totalAtivos++
				soma = soma + precos[i]

				// no empate vale o primeiro: só troca se for estritamente maior ou menor
				se ((posMaior == -1) ou (precos[i] > precos[posMaior]))
				{
					posMaior = i
				}
				se ((posMenor == -1) ou (precos[i] < precos[posMenor]))
				{
					posMenor = i
				}
			}
			senao
			{
				escreva(i + 1, " ", nomes[i], " · Em breve\n")
			}
		}

		se (totalAtivos == 0)
		{
			escreva("Nenhum produto disponível.\n")
		}
		senao
		{
			escreva("\nProdutos à venda: ", totalAtivos, "\n")
			escreva("Preço médio: R$ ", soma / totalAtivos, "\n")
			escreva("Mais caro: ", nomes[posMaior], "\n")
			escreva("Mais barato: ", nomes[posMenor], "\n")
		}
	}
}
