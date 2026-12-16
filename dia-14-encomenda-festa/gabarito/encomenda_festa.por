programa
{
	// Dia 14 · Encomenda de festa com antecedência mínima
	// GABARITO: só abra depois de tentar no caderno!

	inclua biblioteca Calendario --> cal

	const logico MODO_TESTE = verdadeiro   // verdadeiro: hoje é 16/12/2026; falso: usa o relógio
	const inteiro ANTECEDENCIA_MINIMA = 3
	const inteiro ANO_BASE = 2000          // os dias são contados a partir de 01/01/2000

	// Função responsável por ler a encomenda, validar a data e a antecedência e mostrar o resumo.
	funcao inicio()
	{
		inteiro tipo, pessoas, dia, mes, ano
		inteiro faltam

		escreva("=== Encomenda pra festa ===\n")
		escreva("Tipo (1 Torta salgada inteira, 2 Bolo de chocolate inteiro, 3 Personalizada): ")
		leia(tipo)
		escreva("Quantas pessoas? ")
		leia(pessoas)
		escreva("Dia da festa: ")
		leia(dia)
		escreva("Mês: ")
		leia(mes)
		escreva("Ano: ")
		leia(ano)

		se ((tipo < 1) ou (tipo > 3) ou (pessoas < 1))
		{
			escreva("Confere o tipo e o número de pessoas.\n")
		}
		senao se (nao dataValida(dia, mes, ano))
		{
			escreva("Data inválida.\n")
		}
		senao
		{
			faltam = numeroDoDia(dia, mes, ano) - numeroDeHoje()

			se (faltam < 0)
			{
				escreva("Essa data já passou.\n")
			}
			senao se (faltam < ANTECEDENCIA_MINIMA)
			{
				escreva("Faltam só ", faltam, " dias. Pedimos pelo menos ", ANTECEDENCIA_MINIMA, " dias.\n")
			}
			senao
			{
				mostrarResumo(tipo, pessoas, faltam)
			}
		}
	}

	// Função responsável por dar o número do dia de hoje.
	funcao inteiro numeroDeHoje()
	{
		se (MODO_TESTE)
		{
			retorne numeroDoDia(16, 12, 2026)
		}
		retorne numeroDoDia(cal.dia_mes_atual(), cal.mes_atual(), cal.ano_atual())
	}

	// Função responsável por dizer se o ano é bissexto.
	funcao logico anoBissexto(inteiro ano)
	{
		retorne ((ano % 4 == 0) e (ano % 100 != 0)) ou (ano % 400 == 0)
	}

	// Função responsável por dizer quantos dias o mês tem.
	funcao inteiro diasNoMes(inteiro mes, inteiro ano)
	{
		se (mes == 2)
		{
			se (anoBissexto(ano))
			{
				retorne 29
			}
			retorne 28
		}
		se ((mes == 4) ou (mes == 6) ou (mes == 9) ou (mes == 11))
		{
			retorne 30
		}
		retorne 31
	}

	// Função responsável por dizer se a data existe.
	funcao logico dataValida(inteiro dia, inteiro mes, inteiro ano)
	{
		se ((ano < ANO_BASE) ou (mes < 1) ou (mes > 12))
		{
			retorne falso
		}
		retorne (dia >= 1) e (dia <= diasNoMes(mes, ano))
	}

	// Função responsável por contar quantos dias se passaram de 01/01/2000 até a data.
	funcao inteiro numeroDoDia(inteiro dia, inteiro mes, inteiro ano)
	{
		inteiro total = 0

		para (inteiro a = ANO_BASE; a < ano; a++)
		{
			se (anoBissexto(a))
			{
				total = total + 366
			}
			senao
			{
				total = total + 365
			}
		}
		para (inteiro m = 1; m < mes; m++)
		{
			total = total + diasNoMes(m, ano)
		}
		retorne total + dia
	}

	// Procedimento responsável por mostrar o resumo da encomenda aceita.
	funcao mostrarResumo(inteiro tipo, inteiro pessoas, inteiro faltam)
	{
		escolha (tipo)
		{
			caso 1:
				escreva("Encomenda: Torta salgada inteira\n")
				pare
			caso 2:
				escreva("Encomenda: Bolo de chocolate inteiro\n")
				pare
			caso contrario:
				escreva("Encomenda: Personalizada\n")
		}
		escreva("Pessoas: ", pessoas, "\n")
		escreva("Faltam ", faltam, " dias para a festa.\n")

		se (tipo == 3)
		{
			escreva("Valor a combinar.\n")
		}
		senao
		{
			escreva("O valor final é confirmado no WhatsApp.\n")
		}
	}
}
