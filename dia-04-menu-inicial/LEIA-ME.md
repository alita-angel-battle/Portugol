# Dia 04 · Menu inicial

> **Parte do site:** página 1, Home: os caminhos principais do site.
> Gabarito: [`gabarito/menu_inicial.por`](gabarito/menu_inicial.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
`escolha...caso` (visto no simulador de caixa eletrônico e nos slides de sintaxe) e `faca...enquanto` com contador (Módulo 9). Nada novo.

Como a apostila não traz o `escolha...caso`, aqui vai um lembrete:
```
escolha (opcao)
{
	caso 1:
		escreva("Um\n")
		pare
	caso contrario:
		escreva("Outro\n")
}
```

## 2. Regras do site
- A home leva a **quatro caminhos**: Coelho Club, reservar pra retirar, encomenda pra festa e painel da dona.
- Cada caminho vira uma **rota** do site.

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| `opcao`, repetida até 0 | escolher o caminho e contar as telas abertas | nome da tela, opção inválida ou despedida com o total |

## 4. Requisitos
1. Mostrar o menu: `1 Coelho Club`, `2 Reservar pra retirar`, `3 Encomenda pra festa`, `4 Painel da dona`, `0 Sair`.
2. Usar `escolha...caso` com `pare` em cada caso.
3. Cada opção de 1 a 4 mostra `Abrindo: ` e o nome da tela, e soma 1 em `telasVisitadas`.
4. Outra opção mostra `Opção inválida.` e **não** conta.
5. O menu se repete até a pessoa digitar 0.
6. Ao sair, mostrar `Até logo! Telas visitadas: X.`

## 5. Testes

| Teste | Entrada | Resultado esperado |
|---|---|---|
| 01 | `1`, `4`, `0` | Coelho Club, Painel da dona, 2 telas |
| 02 (limite) | `0` | sai direto, 0 telas |
| 03 (limite) | `5`, `-1`, `0` | duas vezes `Opção inválida.`, 0 telas |
| 04 | `2`, `2`, `0` | a mesma tela duas vezes, 2 telas |

**Limitação conhecida:** digitar uma letra interrompe o programa, porque `opcao` é `inteiro`. O Dia 18 resolve.

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa do teste 01, com as colunas `opcao`, caso executado, `telasVisitadas` e "o laço repete?".
2. Apague o `pare` do caso 2. O que aparece ao digitar 2, e quantas telas são contadas?
3. Reescreva o menu com `se...senao se`. Qual versão é mais fácil de ler?
4. `enquanto` ou `faca...enquanto`: qual combina com um menu, e por quê?

## 7. 🐰 Desafio
A opção 1 abre um **submenu** com "Quero fazer parte" e "Já faço parte", como no postal do site. O 0 do submenu volta ao menu principal.

## 8. Aquecimento
Menu do caixa eletrônico: desenhar o fluxograma de uma opção válida e de uma inválida.

## 9. ⚠️ Pegadinhas
- Esquecer o `pare`: o programa continua no caso seguinte.
- Esquecer o `caso contrario`.
- Somar a tela fora dos casos e contar também as opções inválidas.
- Criar um laço que não termina porque a condição não olha para `opcao`.

## 10. 🔌 Ponte para a API
1. Cada opção vira uma rota. Quais seriam o método e o caminho de cada uma?
2. O que a API responde quando alguém pede uma rota que não existe?
