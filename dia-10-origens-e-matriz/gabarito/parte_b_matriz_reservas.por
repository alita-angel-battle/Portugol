programa
{
	// Dia 10 · Parte B · Matriz de reservas da semana (produtos × dias)
	// GABARITO: só abra depois de tentar no caderno!

	const inteiro PRODUTOS = 3
	const inteiro DIAS = 7

	// Função responsável por somar as reservas em uma matriz e mostrar a tabela com os totais.
	funcao inicio()
	{
		cadeia nomesProdutos[PRODUTOS] = {"Torta", "Bolo", "Cookie"}
		cadeia siglasDias[DIAS] = {"Dom", "Seg", "Ter", "Qua", "Qui", "Sex", "Sáb"}
		cadeia nomesDias[DIAS] = {"domingo", "segunda", "terça", "quarta", "quinta", "sexta", "sábado"}
		inteiro reservas[PRODUTOS][DIAS]

		inteiro produto, dia, quantidade
		inteiro somaLinha, somaColuna
		inteiro totalSemana = 0
		inteiro diaMaisCheio = 0
		inteiro maiorDia = 0

		para (inteiro l = 0; l < PRODUTOS; l++)
		{
			para (inteiro c = 0; c < DIAS; c++)
			{
				reservas[l][c] = 0
			}
		}

		escreva("=== Reservas da semana ===\n")
		faca
		{
			escreva("\nProduto (1 Torta, 2 Bolo, 3 Cookie, 0 encerra): ")
			leia(produto)

			se (produto != 0)
			{
				escreva("Dia (1 domingo ... 7 sábado): ")
				leia(dia)
				escreva("Quantidade: ")
				leia(quantidade)

				se ((produto < 1) ou (produto > PRODUTOS) ou (dia < 1) ou (dia > DIAS) ou (quantidade < 1))
				{
					escreva("Reserva inválida.\n")
				}
				senao
				{
					reservas[produto - 1][dia - 1] = reservas[produto - 1][dia - 1] + quantidade
				}
			}
		}
		enquanto (produto != 0)

		// cabeçalho
		escreva("\nProduto")
		para (inteiro c = 0; c < DIAS; c++)
		{
			escreva("\t", siglasDias[c])
		}
		escreva("\tTotal\n")

		// linhas: o total de cada produto no fim da linha
		para (inteiro l = 0; l < PRODUTOS; l++)
		{
			somaLinha = 0
			escreva(nomesProdutos[l])
			para (inteiro c = 0; c < DIAS; c++)
			{
				escreva("\t", reservas[l][c])
				somaLinha = somaLinha + reservas[l][c]
			}
			escreva("\t", somaLinha, "\n")
		}

		// última linha: o total de cada dia (agora a coluna fica parada e a linha anda)
		escreva("Dia")
		para (inteiro c = 0; c < DIAS; c++)
		{
			somaColuna = 0
			para (inteiro l = 0; l < PRODUTOS; l++)
			{
				somaColuna = somaColuna + reservas[l][c]
			}
			escreva("\t", somaColuna)
			totalSemana = totalSemana + somaColuna

			se (somaColuna > maiorDia)   // no empate vale o primeiro dia
			{
				maiorDia = somaColuna
				diaMaisCheio = c
			}
		}
		escreva("\t", totalSemana, "\n\n")

		se (totalSemana == 0)
		{
			escreva("Nenhuma reserva na semana.\n")
		}
		senao
		{
			escreva("Dia mais cheio: ", nomesDias[diaMaisCheio], " (", maiorDia, " reservas)\n")
		}
	}
}
