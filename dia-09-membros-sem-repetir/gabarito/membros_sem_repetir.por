programa
{
	// Dia 09 · Membros do Coelho Club sem repetir o WhatsApp
	// GABARITO: só abra depois de tentar no caderno!

	const inteiro MAX_MEMBROS = 5

	// Função responsável por cadastrar membros, sem repetir o número, até a lista encher.
	funcao inicio()
	{
		cadeia nomes[MAX_MEMBROS]
		cadeia whatsapps[MAX_MEMBROS]
		inteiro totalMembros = 0

		cadeia nome, whatsapp
		inteiro posicao
		caracter continuar = 'S'

		escreva("=== Coelho Club · Membros ===\n")

		enquanto (((continuar == 'S') ou (continuar == 's')) e (totalMembros < MAX_MEMBROS))
		{
			escreva("\nNome: ")
			leia(nome)
			escreva("WhatsApp (só números): ")
			leia(whatsapp)

			// busca linear só nas posições ocupadas
			posicao = -1
			para (inteiro i = 0; i < totalMembros; i++)
			{
				se (whatsapps[i] == whatsapp)
				{
					posicao = i
				}
			}

			se (posicao != -1)
			{
				escreva("Esse WhatsApp já é do Coelho Club.\n")
			}
			senao
			{
				nomes[totalMembros] = nome
				whatsapps[totalMembros] = whatsapp
				totalMembros++
				escreva("Carimbado! Você é do Coelho Club.\n")
			}

			se (totalMembros == MAX_MEMBROS)
			{
				escreva("Lista cheia.\n")
			}
			senao
			{
				escreva("Cadastrar outra pessoa? (S/N) ")
				leia(continuar)
			}
		}

		escreva("\nMembros: ", totalMembros, "\n")
		para (inteiro i = 0; i < totalMembros; i++)
		{
			escreva("- ", nomes[i], "\n")   // os telefones não aparecem na lista
		}
	}
}
