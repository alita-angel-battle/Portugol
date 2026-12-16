programa
{
	// Dia 12 · Validar WhatsApp: DDD + 8 (fixo) ou DDD + 9 (celular)
	// GABARITO: só abra depois de tentar no caderno!

	inclua biblioteca Texto --> tx

	const inteiro TIPO_INVALIDO = 0
	const inteiro TIPO_FIXO = 1
	const inteiro TIPO_CELULAR = 2
	const cadeia DIGITOS = "0123456789"

	// Função responsável por ler o número, classificar e mostrar o resultado.
	funcao inicio()
	{
		cadeia digitado, numero

		escreva("WhatsApp com DDD: ")
		leia(digitado)

		numero = limparNumero(digitado)
		mostrarResultado(tipoNumero(numero), numero)
	}

	// Função responsável por tirar espaço, parênteses e traço do número.
	funcao cadeia limparNumero(cadeia texto)
	{
		texto = tx.substituir(texto, " ", "")
		texto = tx.substituir(texto, "(", "")
		texto = tx.substituir(texto, ")", "")
		texto = tx.substituir(texto, "-", "")
		retorne texto
	}

	// Função responsável por dizer se o texto tem só dígitos.
	funcao logico soTemDigitos(cadeia texto)
	{
		inteiro tamanho = tx.numero_caracteres(texto)

		para (inteiro i = 0; i < tamanho; i++)
		{
			se (tx.posicao_texto(tx.extrair_subtexto(texto, i, i + 1), DIGITOS, 0) == -1)
			{
				retorne falso   // achou um caractere que não é dígito: termina aqui
			}
		}
		retorne verdadeiro
	}

	// Função responsável por classificar o número limpo: inválido, fixo ou celular.
	funcao inteiro tipoNumero(cadeia numero)
	{
		inteiro tamanho = tx.numero_caracteres(numero)

		se (nao soTemDigitos(numero))
		{
			retorne TIPO_INVALIDO
		}
		se (tamanho == 10)
		{
			retorne TIPO_FIXO
		}
		se (tamanho == 11)
		{
			retorne TIPO_CELULAR
		}
		retorne TIPO_INVALIDO
	}

	// Procedimento responsável por mostrar o resultado com o número limpo, que é o que será guardado.
	funcao mostrarResultado(inteiro tipo, cadeia numero)
	{
		se (tipo == TIPO_FIXO)
		{
			escreva("Fixo válido: ", numero, "\n")
		}
		senao se (tipo == TIPO_CELULAR)
		{
			escreva("Celular válido: ", numero, "\n")
		}
		senao
		{
			escreva("Número incompleto: DDD + 8 dígitos (fixo) ou 9 (celular).\n")
		}
	}
}
