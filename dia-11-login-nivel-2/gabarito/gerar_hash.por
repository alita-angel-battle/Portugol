programa
{
	// Ferramenta de administração: gera o hash de uma senha nova.
	// Em um sistema real, seria um script que só quem administra o sistema roda.
	// GABARITO: só abra depois de tentar no caderno!

	inclua biblioteca Texto --> tx

	const cadeia ALFABETO = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%&*()-_=+.,;:?/"
	const inteiro MODULO_HASH = 1000003

	// Função responsável por ler uma senha e mostrar o hash dela.
	funcao inicio()
	{
		cadeia senha

		escreva("Senha nova: ")
		leia(senha)
		escreva("Hash para colocar em HASH_SENHA_DONA: ", gerarHash(senha), "\n")
	}

	// Função responsável por gerar o hash de um texto:
	// hash = (hash * 31 + código da letra) % MODULO_HASH, letra por letra.
	funcao inteiro gerarHash(cadeia texto)
	{
		inteiro hash = 0
		inteiro tamanho = tx.numero_caracteres(texto)
		inteiro tamanhoAlfabeto = tx.numero_caracteres(ALFABETO)

		para (inteiro i = 0; i < tamanho; i++)
		{
			cadeia letra = tx.extrair_subtexto(texto, i, i + 1)
			inteiro codigo = tx.posicao_texto(letra, ALFABETO, 0) + 1

			se (codigo == 0)   // letra fora do alfabeto também precisa mudar o hash
			{
				codigo = tamanhoAlfabeto + 1
			}

			hash = (hash * 31 + codigo) % MODULO_HASH
		}

		retorne hash
	}
}
