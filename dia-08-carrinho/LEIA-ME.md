# Dia 08 · Carrinho

> **Parte do site:** página 3, Reserva, "Produtos e quantidades".
> Gabarito: [`gabarito/carrinho.por`](gabarito/carrinho.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
Acumuladores (Módulos 9 e 10), soma com vetores (Módulo 12) e validação com `faca...enquanto` (Módulo 9). Nada novo.

## 2. Regras do site
- Cada item tem produto, quantidade e preço unitário.
- O total é **calculado pelo sistema**, nunca digitado.
- Com o carrinho vazio, o botão "Continuar" fica bloqueado.

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| `quantidades[i]` de cada produto ativo | validar; somar itens; `subtotal = quantidade * preço`; acumular o total | uma linha por item pedido, total de itens e valor, ou carrinho vazio |

## 4. Requisitos
1. Usar os três produtos à venda, em vetores paralelos de nome, preço e quantidade.
2. Ler a quantidade de cada produto. Negativa mostra `Quantidade inválida.` e **pergunta de novo**.
3. Acumular `totalItens` e `total`.
4. Mostrar só os produtos com quantidade maior que zero, como `2x Torta salgada: R$ 30.0`.
5. No fim, mostrar `3 itens · Total: R$ 42.0`.
6. Se `totalItens` for 0, mostrar só `Seu carrinho está vazio.`

## 5. Testes

| Teste | Torta / bolo / cookie | Resultado esperado |
|---|---|---|
| 01 | 2 / 1 / 0 | 30.0 + 12.0, 3 itens, total 42.0 (igual ao site) |
| 02 (limite) | 0 / 0 / 0 | `Seu carrinho está vazio.` |
| 03 (limite) | 0 / 0 / 1 | só o cookie, total 12.0 |
| 04 (limite) | -1, depois 2 / 0 / 0 | quantidade inválida, pergunta de novo, total 30.0 |

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa do teste 01, com `i`, `quantidades[i]`, `precos[i]`, `subtotal`, `totalItens` e `total`.
2. O que aparece no teste 01 se `total = 0.0` ficar **dentro** do `para`?
3. Quanto dá 3 tortas, 2 bolos e 2 cookies? Monte a conta antes de rodar.
4. Ajuste a mensagem para **1 item** no singular.

## 7. 🐰 Desafio
Criar o vetor `saldos` e recusar quantidade maior que o saldo do produto, juntando com a regra do Dia 05.

## 8. Aquecimento
Desconto de 5%: aplicar ao total do carrinho. É só treino; o site não tem essa regra.

## 9. ⚠️ Pegadinhas
- Não iniciar o acumulador com 0.
- Confundir `totalItens` (soma das quantidades) com o número de produtos diferentes.
- Ler a quantidade em um vetor e o preço em outra posição.
- Validar com `se` e seguir em frente com o valor errado.

## 10. 🔌 Ponte para a API
1. O site manda os itens e também o total. Por que o servidor **ignora** o total e calcula de novo?
2. Se o preço da torta mudar amanhã, o que precisa estar gravado em cada item da reserva?
