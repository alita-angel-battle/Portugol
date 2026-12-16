# Dia 16 · Resumo e código da reserva

> **Parte do site:** página 3, Reserva: o resumo e a mensagem pronta para o WhatsApp.
> Gabarito: [`gabarito/resumo_reserva.por`](gabarito/resumo_reserva.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
Funções com retorno de `cadeia` (Módulo 14), junção de textos com `+` (Módulo 5), acumulador de texto e `Util.sorteia`, visto na lista de matrizes. Nada novo.

## 2. Regras do site
- A mensagem traz itens, total, local, dia, nome e código da reserva.
- A reserva nasce como "pendente" e "a pagar".
- O site abre o WhatsApp com o texto pronto. A cliente só envia.

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| quantidades dos três produtos e nome | validar; somar o total; sortear um código que ainda não existe; montar o texto | mensagem pronta, ou aviso do que faltou |

## 4. Requisitos
Seis funções, contando `inicio`:

```
funcao inteiro gerarCodigo()
funcao logico codigoExiste(inteiro codigo)
funcao inteiro calcularTotal(inteiro quantidades[])
funcao cadeia montarItens(inteiro quantidades[])
funcao cadeia montarMensagem(inteiro quantidades[], cadeia nome, inteiro codigo)
```

1. Guardar os preços como `inteiro` (15, 12, 12), para o texto sair `R$ 30`, como no site.
2. Sem itens ou sem nome, mostrar `Faltou o pedido ou o nome.`
3. O código tem 4 dígitos, de 1000 a 9999, e é sorteado de novo se já existir.
4. Com `MODO_TESTE`, o código é `1001 + totalReservas`, para o teste dar sempre o mesmo resultado.
5. `montarItens` pula os produtos com quantidade 0.
6. `montarMensagem` devolve o texto inteiro. Quem escreve na tela é `inicio`.

## 5. Testes (MODO_TESTE = verdadeiro)

| Teste | Torta / bolo / cookie / nome | Resultado esperado |
|---|---|---|
| 01 | 2 / 1 / 0 / Maria | a mensagem abaixo, total R$ 42, reserva 1001 |
| 02 (limite) | 0 / 0 / 1 / Ana | só a linha do cookie, total R$ 12 |
| 03 (limite) | 0 / 0 / 0 / Maria | `Faltou o pedido ou o nome.` |
| 04 (limite) | 1 / 0 / 0 / vazio | `Faltou o pedido ou o nome.` |
| 05 | `MODO_TESTE = falso`, duas execuções | códigos de 4 dígitos, em geral diferentes |

Mensagem do teste 01:

```
Oi! Vim pelo site e quero reservar:
• 2× Torta salgada (R$ 30)
• 1× Bolo de chocolate, pedaço (R$ 12)
Total: R$ 42
Retirada: Feira de Santo Antônio, quarta
Nome: Maria
Reserva nº 1001
```

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa de `montarItens` no teste 01: o valor de `texto` depois de cada volta.
2. Quanto dá `"Total: " + 30 + 12`? E `"Total: " + (30 + 12)`?
3. Com os códigos 1001 e 1002 guardados, faça o teste de mesa de `codigoExiste` com 1002 e com 1003.
4. Se `gerarCodigo` usasse um código fixo no modo de teste, o que o laço faria na segunda reserva?

## 7. 🐰 Desafio
Montar também a mensagem da encomenda de festa (Dia 14), com tipo, pessoas, data e observações. A linha `Obs.:` só aparece se houver observação.

## 8. Aquecimento
Matriz com números sorteados: rever `sorteia` e os dois limites, que também podem sair.

## 9. ⚠️ Pegadinhas
- Escrever na tela dentro da função que deveria devolver o texto.
- Começar `texto` sem valor, no lugar de `""`.
- Esquecer o `\n` no fim de cada linha.
- Somar números no meio de um texto sem parênteses.

## 10. 🔌 Ponte para a API
1. O link do WhatsApp leva o texto na URL. O que acontece com espaço, acento e quebra de linha?
2. Dinheiro em real pode perder centavos nas contas. Como o banco deveria guardar R$ 15,50?
