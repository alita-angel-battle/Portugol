programa
{
	// Dia 04 · Menu inicial do site
	// GABARITO: só abra depois de tentar no caderno!

	// Função responsável por mostrar o menu até a pessoa sair e contar as telas abertas.
	funcao inicio()
	{
		inteiro opcao
		inteiro telasVisitadas = 0

		faca
		{
			escreva("\n=== Coelho Café ===\n")
			escreva("1 Coelho Club\n2 Reservar pra retirar\n3 Encomenda pra festa\n4 Painel da dona\n0 Sair\n")
			escreva("Opção: ")
			leia(opcao)

			escolha (opcao)
			{
				caso 1:
					escreva("Abrindo: Coelho Club\n")
					telasVisitadas++
					pare
				caso 2:
					escreva("Abrindo: Reservar pra retirar\n")
					telasVisitadas++
					pare
				caso 3:
					escreva("Abrindo: Encomenda pra festa\n")
					telasVisitadas++
					pare
				caso 4:
					escreva("Abrindo: Painel da dona\n")
					telasVisitadas++
					pare
				caso 0:
					pare
				caso contrario:
					escreva("Opção inválida.\n")
			}
		}
		enquanto (opcao != 0)

		escreva("Até logo! Telas visitadas: ", telasVisitadas, ".\n")
	}
}
