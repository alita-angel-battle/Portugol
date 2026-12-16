programa
{
	// Dia 13 · Prazo de reserva e janela de retirada
	// GABARITO: só abra depois de tentar no caderno!

	inclua biblioteca Calendario --> cal

	const logico MODO_TESTE = verdadeiro   // verdadeiro: digita a hora; falso: usa o relógio
	const inteiro PRAZO = 990              // 16:30 em minutos
	const inteiro INICIO_RETIRADA = 1080   // 18:00
	const inteiro FIM_RETIRADA = 1200      // 20:00

	// Função responsável por obter a hora e mostrar a situação da reserva e da retirada.
	funcao inicio()
	{
		inteiro agora = obterAgora()
		inteiro faltam

		se (agora == -1)
		{
			escreva("Horário inválido.\n")
		}
		senao
		{
			se (reservaAberta(agora))
			{
				faltam = PRAZO - agora
				se (faltam == 1)
				{
					escreva("Reservas abertas. Falta 1 minuto.\n")
				}
				senao
				{
					escreva("Reservas abertas. Faltam ", faltam, " minutos.\n")
				}
			}
			senao
			{
				escreva("As reservas pra hoje encerraram às ", formatarHora(PRAZO), ". Escolha outro dia.\n")
			}
			escreva("Retirada: ", situacaoRetirada(agora), "\n")
		}
	}

	// Função responsável por converter hora e minuto em minutos desde a meia-noite.
	funcao inteiro emMinutos(inteiro hora, inteiro minuto)
	{
		retorne hora * 60 + minuto
	}

	// Função responsável por obter a hora atual em minutos (-1 se o horário for inválido).
	funcao inteiro obterAgora()
	{
		inteiro hora, minuto

		se (MODO_TESTE)
		{
			escreva("Hora: ")
			leia(hora)
			escreva("Minuto: ")
			leia(minuto)
		}
		senao
		{
			hora = cal.hora_atual(falso)   // falso = formato de 24 horas
			minuto = cal.minuto_atual()
		}

		se ((hora < 0) ou (hora > 23) ou (minuto < 0) ou (minuto > 59))
		{
			retorne -1
		}
		retorne emMinutos(hora, minuto)
	}

	// Função responsável por dizer se ainda dá para reservar para hoje (o prazo está incluído).
	funcao logico reservaAberta(inteiro agora)
	{
		retorne agora <= PRAZO
	}

	// Função responsável por descrever a situação da janela de retirada.
	funcao cadeia situacaoRetirada(inteiro agora)
	{
		se (agora < INICIO_RETIRADA)
		{
			retorne "ainda não começou."
		}
		se (agora <= FIM_RETIRADA)
		{
			retorne "pode retirar."
		}
		retorne "não retirada, o produto volta pra venda."
	}

	// Função responsável por escrever minutos como hh:mm (545 vira "09:05").
	funcao cadeia formatarHora(inteiro total)
	{
		inteiro hora = total / 60
		inteiro minuto = total % 60
		cadeia texto = ""

		se (hora < 10)
		{
			texto = "0"
		}
		texto = texto + hora + ":"
		se (minuto < 10)
		{
			texto = texto + "0"
		}
		retorne texto + minuto
	}
}
