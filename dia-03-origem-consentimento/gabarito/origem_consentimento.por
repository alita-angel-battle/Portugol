programa
{
	// Dia 03 · Como conheceu o Coelho Café + consentimento (LGPD)
	// GABARITO: só abra depois de tentar no caderno!

	inclua biblioteca Texto --> tx

	const inteiro MAX_OUTRO = 40

	// Função responsável por ler a origem e o consentimento e dizer se podem ser salvos.
	funcao inicio()
	{
		inteiro origem
		inteiro tamanho
		cadeia origemOutro
		caracter consentimento
		logico origemValida, outroValido, autorizou

		escreva("Como você conheceu o Coelho Café?\n")
		escreva("1 Feira\n2 Senai\n3 Instagram\n4 Indicação\n5 Outro\n")
		escreva("Opção: ")
		leia(origem)

		origemValida = (origem >= 1) e (origem <= 5)
		outroValido = verdadeiro   // só a opção 5 tem texto para conferir

		se (nao origemValida)
		{
			escreva("Escolhe uma opção.\n")
		}

		se (origem == 5)
		{
			escreva("Conta pra gente como foi: ")
			leia(origemOutro)
			tamanho = tx.numero_caracteres(origemOutro)
			escreva(tamanho, "/", MAX_OUTRO, "\n")

			se (tamanho == 0)
			{
				escreva("Escreve como você conheceu.\n")
				outroValido = falso
			}
			senao se (tamanho > MAX_OUTRO)
			{
				escreva("Passou do limite de 40 caracteres.\n")
				outroValido = falso
			}
		}

		escreva("Autoriza o Coelho Café a te mandar mensagens pelo WhatsApp? (S/N) ")
		leia(consentimento)
		autorizou = (consentimento == 'S') ou (consentimento == 's')

		se (nao autorizou)
		{
			escreva("Marca aqui pra gente poder te mandar mensagens.\n")
		}

		se ((origemValida) e (outroValido) e (autorizou))
		{
			escreva("Origem e consentimento aceitos!\n")
		}
		senao
		{
			escreva("Nada foi salvo.\n")
		}
	}
}
