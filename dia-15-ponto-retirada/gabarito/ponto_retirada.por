programa
{
	// Dia 15 · Ponto de retirada por bairro e CEP (só Vitória)
	// GABARITO: só abra depois de tentar no caderno!

	inclua biblioteca Texto --> tx

	const inteiro TOTAL_BAIRROS = 10
	const inteiro TOTAL_REGIOES = 9
	const inteiro TOTAL_PONTOS = 3
	const cadeia DIGITOS = "0123456789"

	// Vetores paralelos: bairros[i] fica na região regioes[i]
	cadeia bairros[TOTAL_BAIRROS] = {"centro", "santo antônio", "caratoíra", "jucutuquara", "maruípe",
		"praia do canto", "goiabeiras", "são pedro", "jardim camburi", "jardim da penha"}
	inteiro regioes[TOTAL_BAIRROS] = {0, 1, 1, 2, 3, 4, 5, 6, 7, 8}

	// O ponto de teste é inventado, para a ordenação ter o que ordenar
	cadeia pontos[TOTAL_PONTOS] = {"Ponto de teste (Jardim da Penha)", "Feira de Santo Antônio", "Quadra da Novo Império"}

	// grau[região][ponto]: 0 mesma região, 1 perto, 2 longe (exemplos, não medidas)
	inteiro grau[TOTAL_REGIOES][TOTAL_PONTOS] = {
		{2, 1, 1},   // 0 Centro
		{2, 0, 0},   // 1 Santo Antônio
		{2, 2, 2},   // 2 Jucutuquara
		{1, 2, 2},   // 3 Maruípe
		{1, 2, 2},   // 4 Praia do Canto
		{1, 2, 2},   // 5 Goiabeiras
		{2, 1, 1},   // 6 São Pedro
		{1, 2, 2},   // 7 Jardim Camburi
		{0, 2, 2}    // 8 Jardim da Penha
	}

	// Função responsável por ler CEP e bairro e mostrar os pontos do mais perto ao mais longe.
	funcao inicio()
	{
		cadeia cep, bairro
		inteiro posicao, regiao
		inteiro ordem[TOTAL_PONTOS] = {0, 1, 2}

		escreva("CEP: ")
		leia(cep)
		cep = limparCep(cep)

		se (nao cepDeVitoria(cep))
		{
			escreva("Esse CEP não é de Vitória.\n")
			retorne
		}

		escreva("Bairro: ")
		leia(bairro)
		posicao = buscarBairro(bairro)

		se (posicao == -1)
		{
			escreva("Bairro não encontrado.\n")
		}
		senao
		{
			regiao = regioes[posicao]
			ordenarPontos(regiao, ordem)
			mostrarPontos(regiao, ordem)
		}
	}

	// Função responsável por tirar o traço e os espaços do CEP.
	funcao cadeia limparCep(cadeia cep)
	{
		cep = tx.substituir(cep, "-", "")
		retorne tx.substituir(cep, " ", "")
	}

	// Função responsável por dizer se o CEP (sem traço) é de Vitória: 29000-001 a 29099-999.
	funcao logico cepDeVitoria(cadeia cep)
	{
		se (tx.numero_caracteres(cep) != 8)
		{
			retorne falso
		}
		para (inteiro i = 0; i < 8; i++)
		{
			se (tx.posicao_texto(tx.extrair_subtexto(cep, i, i + 1), DIGITOS, 0) == -1)
			{
				retorne falso
			}
		}
		retorne (tx.extrair_subtexto(cep, 0, 3) == "290") e (cep != "29000000")
	}

	// Função responsável por achar a posição do bairro no vetor (-1 = não achou).
	funcao inteiro buscarBairro(cadeia bairro)
	{
		bairro = tx.caixa_baixa(bairro)

		para (inteiro i = 0; i < TOTAL_BAIRROS; i++)
		{
			se (bairros[i] == bairro)
			{
				retorne i
			}
		}
		retorne -1
	}

	// Procedimento responsável por ordenar o vetor ordem pelo grau (bubble sort; no empate não troca).
	funcao ordenarPontos(inteiro regiao, inteiro ordem[])
	{
		inteiro auxiliar

		para (inteiro volta = 0; volta < TOTAL_PONTOS - 1; volta++)
		{
			para (inteiro j = 0; j < TOTAL_PONTOS - 1 - volta; j++)
			{
				se (grau[regiao][ordem[j]] > grau[regiao][ordem[j + 1]])
				{
					auxiliar = ordem[j]
					ordem[j] = ordem[j + 1]
					ordem[j + 1] = auxiliar
				}
			}
		}
	}

	// Procedimento responsável por mostrar os pontos numerados, na ordem, com o grau.
	funcao mostrarPontos(inteiro regiao, inteiro ordem[])
	{
		escreva("Pontos de retirada, do mais perto ao mais longe:\n")
		para (inteiro i = 0; i < TOTAL_PONTOS; i++)
		{
			escreva(i + 1, ". ", pontos[ordem[i]], " (grau ", grau[regiao][ordem[i]], ")\n")
		}
	}
}
