programa
{
	// Dia 01 - Login do Painel da dona
	// O programa pede a senha até a pessoa acertar.

	funcao inicio()
	{
		cadeia senha, resposta

		senha = "123*abc"

		faca
		{
			escreva("Insira a senha da dona: ")
			leia(resposta)

			se (resposta != senha)
			{
				escreva("Senha incorreta. Tente de novo.\n")
			}
		}
		enquanto (resposta != senha)

		escreva("Bem-vinda ao Painel da dona!\n")
	}
}
