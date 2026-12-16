# Dia 05 · Produto esgotado no dia

> **Parte do site:** página 3, Reserva, estado "Esgotado no dia".
> Gabarito: [`gabarito/produto_esgotado.por`](gabarito/produto_esgotado.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
Operadores aritméticos (Módulo 6) e condicionais encadeadas (Módulo 8). Nada novo.

## 2. Regras do site
- **Saldo = lote − reservas.** A reserva é bloqueada quando o saldo zera.
- Os status da reserva são: pendente, confirmada, retirada e não retirada.
- Reserva **não retirada** devolve o produto para a venda.
- A nota do site desconta só pendentes e confirmadas. O exercício desconta **também as retiradas**: sem isso, o saldo aumenta quando a cliente busca a torta, e o sistema vende um produto que já saiu.

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| `lote`, `pendentes`, `confirmadas`, `retiradas`, `pedida` | `saldo = lote - (pendentes + confirmadas + retiradas)`; comparar com o pedido | saldo do dia e a resposta: pode reservar, não cabe ou esgotado |

## 4. Requisitos
1. Ler as cinco quantidades como `inteiro`.
2. Se o lote ou alguma reserva for negativo, mostrar `Quantidade inválida.` e parar.
3. Se o pedido for menor que 1, mostrar `Escolha pelo menos 1 unidade.` e parar.
4. Calcular e mostrar `Saldo do dia: X.`
5. Saldo zero ou negativo mostra `Torta salgada esgotada nesse dia. Troque o dia ou tire do pedido.`
6. Pedido maior que o saldo mostra `Quantidade maior que o saldo: restam X.`
7. Nos outros casos, mostrar `Pode reservar! Depois deste pedido restam X.`

## 5. Testes
Os números repetem o sábado de exemplo do painel: 7 tortas pendentes e 2 retiradas.

| Teste | Lote / pendentes / confirmadas / retiradas / pedido | Resultado esperado |
|---|---|---|
| 01 (limite) | 10 / 7 / 0 / 2 / 1 | saldo 1, pode reservar, restam 0 |
| 02 (limite) | 10 / 7 / 0 / 2 / 2 | saldo 1, quantidade maior que o saldo |
| 03 (limite) | 9 / 7 / 0 / 2 / 1 | saldo 0, esgotada |
| 04 | 8 / 7 / 0 / 2 / 1 | saldo -1, esgotada |
| 05 (limite) | 10 / 7 / 0 / 2 / 0 | `Escolha pelo menos 1 unidade.` |
| 06 | 10 / -1 / 0 / 2 / 1 | `Quantidade inválida.` |
| 07 (limite) | 0 / 0 / 0 / 0 / 1 | saldo 0, esgotada |

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa dos testes 01, 02 e 03, com `reservadas`, `saldo` e a condição que deu verdadeiro.
2. Com lote 10 e 3 reservas **não retiradas**, qual é o saldo? Por que elas não entram na conta?
3. Inverta a ordem: teste primeiro `pedida > saldo` e depois `saldo <= 0`. Que mensagem o teste 03 mostra?
4. O teste 04 tem saldo negativo. Como isso pode acontecer na vida real?

## 7. 🐰 Desafio
Mostrar a **porcentagem** do lote já reservada, usando `real`, e o aviso `Últimas unidades!` a partir de 80%.

## 8. Aquecimento
Desconto de 5% em um produto: rever a ordem das operações e o tipo `real`.

## 9. ⚠️ Pegadinhas
- Faltar parênteses: `lote - pendentes + confirmadas` **soma** o que deveria subtrair.
- Testar a condição mais ampla antes da mais restrita.
- Usar `saldo < 0` no lugar de `<= 0` e vender com saldo zero.
- Dividir inteiro por inteiro no desafio: `9 / 10` dá 0.

## 10. 🔌 Ponte para a API
1. Duas pessoas pedem a última torta no mesmo segundo. O que o servidor precisa fazer para não vender duas?
2. O saldo deve ser uma coluna guardada ou um cálculo feito a cada consulta?
