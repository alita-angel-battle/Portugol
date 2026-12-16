programa
{
	// Dia 05 · Produto esgotado no dia
	// GABARITO: só abra depois de tentar no caderno!

	// Função responsável por calcular o saldo do dia e responder se o pedido cabe.
	funcao inicio()
	{
		inteiro lote, pendentes, confirmadas, retiradas, pedida
		inteiro saldo

		escreva("=== Torta salgada · saldo do dia ===\n")
		escreva("Lote do dia: ")
		leia(lote)
		escreva("Reservas pendentes: ")
		leia(pendentes)
		escreva("Reservas confirmadas: ")
		leia(confirmadas)
		escreva("Reservas já retiradas: ")
		leia(retiradas)
		escreva("Quantas você quer reservar? ")
		leia(pedida)

		se ((lote < 0) ou (pendentes < 0) ou (confirmadas < 0) ou (retiradas < 0))
		{
			escreva("Quantidade inválida.\n")
		}
		senao se (pedida < 1)
		{
			escreva("Escolha pelo menos 1 unidade.\n")
		}
		senao
		{
			// não retiradas não entram: o produto volta para a venda
			saldo = lote - (pendentes + confirmadas + retiradas)
			escreva("Saldo do dia: ", saldo, ".\n")

			se (saldo <= 0)   // a condição mais restrita vem primeiro
			{
				escreva("Torta salgada esgotada nesse dia. Troque o dia ou tire do pedido.\n")
			}
			senao se (pedida > saldo)
			{
				escreva("Quantidade maior que o saldo: restam ", saldo, ".\n")
			}
			senao
			{
				escreva("Pode reservar! Depois deste pedido restam ", saldo - pedida, ".\n")
			}
		}
	}
}
