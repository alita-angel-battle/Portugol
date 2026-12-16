programa
{
	// Ferramenta de administração: gera o hash de uma senha nova.
	// Em um sistema real, seria um script que só quem administra o sistema roda.
	// GABARITO: só abra depois de tentar no caderno!

	inclua biblioteca Texto --> tx

	const cadeia ALFABETO = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%&*()-_=+.,;:?/"
	const inteiro MODULO_HASH = 1000003

	funcao inicio()
	{
		cadeia senha

		escreva("Senha nova: ")
		leia(senha)
		escreva("Hash para colocar em HASH_SENHA_DONA: ", gerar_hash(senha), "\n")
	}

	funcao inteiro gerar_hash(cadeia texto)
	{
		inteiro hash = 0
		inteiro tamanho = tx.numero_caracteres(texto)

		para (inteiro i = 0; i < tamanho; i++)
		{
			cadeia letra = tx.extrair_subtexto(texto, i, i + 1)
			inteiro codigo = tx.posicao_texto(letra, ALFABETO, 0) + 1

			hash = (hash * 31 + codigo) % MODULO_HASH
		}

		retorne hash
	}
}
