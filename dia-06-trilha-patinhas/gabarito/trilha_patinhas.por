programa
{
	// Dia 06 · Trilha de patinhas (cartão fidelidade)
	// GABARITO: só abra depois de tentar no caderno!

	const inteiro PATINHAS_PREMIO = 10

	// Função responsável por somar patinhas a cada pedido pago e retirado e mostrar a trilha.
	funcao inicio()
	{
		inteiro patinhas, trilha, posicao
		caracter pago, retirado, continuar
		logico valePatinha

		escreva("=== Trilha de patinhas ===\n")
		escreva("Quantas patinhas você já tem? ")
		leia(patinhas)

		faca
		{
			escreva("\nO pedido está pago? (S/N) ")
			leia(pago)
			escreva("O pedido foi retirado? (S/N) ")
			leia(retirado)

			valePatinha = ((pago == 'S') ou (pago == 's')) e ((retirado == 'S') ou (retirado == 's'))

			se (valePatinha)
			{
				patinhas++
				escreva("+1 patinha!\n")

				// o prêmio só é conferido quando uma patinha nova entra
				se (patinhas % PATINHAS_PREMIO == 0)
				{
					escreva("Sua próxima torta é por conta do coelho!\n")
				}
			}
			senao
			{
				escreva("Ainda não vale patinha.\n")
			}

			// a trilha nunca zera: só a posição recomeça
			trilha = patinhas / PATINHAS_PREMIO + 1
			posicao = patinhas % PATINHAS_PREMIO
			escreva("Patinhas: ", patinhas, " · Trilha ", trilha, " · posição ", posicao, " · faltam ", PATINHAS_PREMIO - posicao, " para o prêmio.\n")

			escreva("Outro pedido? (S/N) ")
			leia(continuar)
		}
		enquanto ((continuar == 'S') ou (continuar == 's'))
	}
}
