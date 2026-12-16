programa
{
	// Dia 02 · Cadastro no Coelho Club: nome e WhatsApp obrigatórios
	// GABARITO: só abra depois de tentar no caderno!

	// Função responsável por ler nome e WhatsApp, conferir os campos vazios e responder.
	funcao inicio()
	{
		cadeia nome, whatsapp
		inteiro camposVazios = 0

		escreva("=== Coelho Club · Cadastro ===\n")
		escreva("Nome: ")
		leia(nome)
		escreva("WhatsApp (com DDD): ")
		leia(whatsapp)

		// checagens independentes: dois se separados, e não senao se
		se (nome == "")
		{
			escreva("Escreve seu nome aqui.\n")
			camposVazios++
		}
		se (whatsapp == "")
		{
			escreva("Precisamos do seu WhatsApp.\n")
			camposVazios++
		}

		se (camposVazios == 0)
		{
			escreva("Cadastro recebido, ", nome, "!\n")
		}
		senao se (camposVazios == 1)
		{
			escreva("Faltou preencher 1 campo. Nada foi salvo.\n")
		}
		senao
		{
			escreva("Faltou preencher ", camposVazios, " campos. Nada foi salvo.\n")
		}
	}
}
