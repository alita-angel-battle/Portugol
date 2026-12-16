# Dia 01 · Login do Painel da dona

> **Parte do site:** página 6, Painel da dona.
> Só a dona do Coelho Café pode ver as reservas, então o painel começa pedindo uma senha.

> 🚀 **Já programa?** Depois deste básico, faça o [Nível 2](NIVEL-2.md): o mesmo login com hash, bloqueio progressivo e log de auditoria, como num sistema de verdade. E depois o [Nível 3](NIVEL-3.md): cadastro, confirmação por e-mail e recuperação de senha.

## O que eu vou aprender hoje

- **Variável**: uma "caixinha" com nome, onde o programa guarda um valor.
- **`cadeia`**: o tipo de variável que guarda texto.
- **`=` e `==`**: a diferença entre *guardar* e *comparar*.
- **`faca...enquanto`**: um laço que repete um bloco de código **enquanto** uma condição for verdadeira.

---

## 1. Meu exercício original

Ele está em [`Laco_Senha_original.por`](Laco_Senha_original.por). Ficou guardado para eu ver depois o quanto evoluí. 💪

Ele tinha três detalhes:

| Linha original | O problema | Como fica |
|---|---|---|
| `cadeia  senha resposta` | Faltou a vírgula entre os nomes das variáveis | `cadeia senha, resposta` |
| `senha == "123*abc"` | `==` **compara**, não guarda. Para guardar, uso um `=` só | `senha = "123*abc"` |
| `senha == resposta` | Essa linha estava sobrando. Ela comparava e jogava o resultado fora | apagar a linha |

E mais uma melhoria: a senha é guardada **antes** do laço, porque ela não muda. Só a resposta muda a cada tentativa.

### A regra de ouro de hoje

```
=    guarda um valor na variável      →  senha = "123*abc"
==   pergunta se dois valores são iguais     →  resposta == senha   (verdadeiro ou falso)
!=   pergunta se são diferentes              →  resposta != senha   (verdadeiro ou falso)
```

---

## 2. O código corrigido, linha a linha

Arquivo: [`login_painel.por`](login_painel.por)

```
programa
{
	funcao inicio()
	{
		cadeia senha, resposta          // cria duas caixinhas de texto

		senha = "123*abc"               // guarda a senha certa

		faca                            // FAÇA isto...
		{
			escreva("Insira a senha da dona: ")
			leia(resposta)              // guarda o que a pessoa digitou

			se (resposta != senha)      // se errou...
			{
				escreva("Senha incorreta. Tente de novo.\n")
			}
		}
		enquanto (resposta != senha)    // ...ENQUANTO a resposta for diferente da senha

		escreva("Bem-vinda ao Painel da dona!\n")   // só chega aqui quem acertou
	}
}
```

**Por que `faca...enquanto` e não só `enquanto`?**
No `faca...enquanto` o bloco roda **pelo menos uma vez** antes de testar a condição.
Faz sentido aqui: o programa sempre precisa pedir a senha pelo menos uma vez.

O `\n` dentro do texto significa "pule para a próxima linha".

---

## 3. ✍️ No caderno: teste de mesa

O teste de mesa é "ser o computador" com lápis e papel. Copie a tabela e preencha uma linha para cada tentativa.

A pessoa digita, nesta ordem: `abc123`, depois `123abc`, depois `123*abc`.

| Tentativa | `senha` | `resposta` | `resposta != senha`? | O que aparece na tela | O laço repete? |
|---|---|---|---|---|---|
| 1 | 123*abc | abc123 | | | |
| 2 | | | | | |
| 3 | | | | | |

Depois responda:
- Quantas vezes apareceu "Senha incorreta"?
- Em qual tentativa apareceu "Bem-vinda ao Painel da dona!"?

---

## 4. ✍️ No caderno: exercícios

1. **Verdadeiro ou falso?** Com `senha = "123*abc"`:
   - a) `"123*abc" == senha`
   - b) `"123*ABC" == senha` *(dica: letra maiúscula e minúscula contam!)*
   - c) `"123*abc " != senha` *(repare no espaço no final)*

2. **Guardar ou comparar?** Diga se cada linha guarda (`=`) ou compara (`==`), e corrija as que estiverem erradas para o que se pede:
   - a) Guardar o nome da loja: `loja == "Coelho Café"`
   - b) Perguntar se o produto é torta: `produto = "torta"`

3. **Escreva à mão** o programa `login_painel.por` inteiro, sem olhar. Depois confira.

---

## 5. 🐰 Desafio (escreva no caderno antes de testar)

As notas do site dizem: *"limitar tentativas"*.
Mude o programa para que a dona tenha **no máximo 3 tentativas**.

- Se acertar → `Bem-vinda ao Painel da dona!`
- Se errar 3 vezes → `Painel bloqueado. Tente mais tarde.`

**Dicas:**
- Crie uma variável `inteiro tentativas = 0` e some 1 a cada volta: `tentativas = tentativas + 1`
- O laço agora precisa de **duas** condições juntas: *repetir enquanto errou **e** ainda tem tentativas*. Em Portugol, o "e" se escreve `e`.
- Depois do laço, use um `se` para decidir qual mensagem mostrar.

---

## 6. 🔌 E na API?

O que fiz hoje é a lógica de uma **rota de login**: recebe a senha digitada, compara com a senha certa e libera ou não o acesso.

Na API de verdade há duas diferenças importantes (vou estudar mais para frente):
- A senha **nunca** fica escrita no código como `"123*abc"`. Ela é guardada "embaralhada" (isso se chama *hash*), e a API compara os embaralhados.
- O limite de tentativas do desafio existe de verdade em sistemas reais, para impedir que alguém fique chutando senhas.

---

✅ **Terminei o dia quando:** fiz o teste de mesa, os exercícios, tentei o desafio no papel e testei no Portugol Studio.
