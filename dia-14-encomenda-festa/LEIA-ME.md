# Dia 14 · Encomenda de festa

> **Parte do site:** página 4, Festa: o formulário de encomenda.
> Gabarito: [`gabarito/encomenda_festa.por`](gabarito/encomenda_festa.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
Funções que chamam funções (Módulo 14), `para` com acumulador (Módulo 10) e condições compostas (Módulo 7).
Usa a Calendario do Dia 13: `cal.dia_mes_atual()`, `cal.mes_atual()` e `cal.ano_atual()`. Nada novo.

## 2. Regras do site
- Tipos: 1 torta salgada inteira, 2 bolo de chocolate inteiro, 3 encomenda personalizada.
- A encomenda precisa de uma antecedência mínima. O site não diz quantos dias; o exemplo usa **3**.
- A personalizada tem valor a combinar. Nas outras, o valor final é confirmado no WhatsApp.

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| tipo, pessoas, dia, mês, ano | validar; transformar cada data em um número de dias; subtrair | motivo da recusa, ou resumo com os dias que faltam |

A ideia central: **contar quantos dias se passaram desde 2000 até cada data**. Com dois números, a antecedência é uma subtração. É a mesma ideia do Dia 13, que transformou horas em minutos.

## 4. Requisitos
Sete funções, contando `inicio`:

```
funcao inteiro numeroDeHoje()                  // MODO_TESTE fixa 16/12/2026
funcao logico anoBissexto(inteiro ano)
funcao inteiro diasNoMes(inteiro mes, inteiro ano)
funcao logico dataValida(inteiro dia, inteiro mes, inteiro ano)
funcao inteiro numeroDoDia(inteiro dia, inteiro mes, inteiro ano)
funcao mostrarResumo(inteiro tipo, inteiro pessoas, inteiro faltam)
```

1. Tipo fora de 1 a 3 ou menos de 1 pessoa mostra `Confere o tipo e o número de pessoas.`
2. Data que não existe mostra `Data inválida.`
3. Data anterior a hoje mostra `Essa data já passou.`
4. Menos de `ANTECEDENCIA_MINIMA` dias mostra `Faltam só X dias. Pedimos pelo menos 3 dias.`
5. Data aceita mostra as pessoas, os dias que faltam e a frase do valor: `Valor a combinar.` para o tipo 3, ou `O valor final é confirmado no WhatsApp.`
6. O ano é bissexto se divide por 4 e não por 100, **ou** se divide por 400.

## 5. Testes (MODO_TESTE = verdadeiro, hoje = 16/12/2026)

| Teste | Tipo / pessoas / data | Resultado esperado |
|---|---|---|
| 01 (limite) | 1 / 20 / 19/12/2026 | aceita, faltam 3 dias |
| 02 (limite) | 1 / 20 / 18/12/2026 | recusa, faltam só 2 dias |
| 03 (limite) | 2 / 10 / 16/12/2026 | recusa, faltam só 0 dias |
| 04 (limite) | 2 / 10 / 15/12/2026 | `Essa data já passou.` |
| 05 | 3 / 1 / 01/01/2027 | aceita na virada do ano, faltam 16, valor a combinar |
| 06 (limite) | 1 / 20 / 29/02/2027 | `Data inválida.` |
| 07 (limite) | 1 / 20 / 29/02/2028 | aceita, faltam 440 |
| 08 (limite) | 1 / 20 / 31/04/2027 | `Data inválida.` |
| 09 (limite) | 1 / 0 / 19/12/2026 e 4 / 5 / 19/12/2026 | `Confere o tipo e o número de pessoas.` |
| 10 | 1 / 5 / 01/13/2027 | `Data inválida.` |

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa de `anoBissexto` com 2026, 2028, 2000 e 2100.
2. Conte à mão os dias de 16/12/2026 a 01/01/2027 e compare com o teste 05.
3. Desenhe quais funções `numeroDoDia` chama, direta e indiretamente.
4. Por que `dataValida` vem antes da conta dos dias?

## 7. 🐰 Desafio
Receber só dd/mm, como no site, e descobrir o ano: se a data deste ano já passou, é a do ano que vem.

## 8. Aquecimento
Função que devolve a média: reescrever uma expressão composta com parênteses e conferir a ordem.

## 9. ⚠️ Pegadinhas
- Comparar só o dia: 01/01 parece menor que 16/12.
- Tratar todo mês como 30 dias.
- Faltar parênteses na regra do bissexto, que mistura `e` e `ou`.
- Recusar exatamente 3 dias por usar `<=` no lugar de `<`.

## 10. 🔌 Ponte para a API
1. A antecedência mínima fica no código ou em uma tabela de configurações que a dona altera?
2. Torta inteira tem preço, e a personalizada é a combinar. Como a tabela `encomendas` guarda um valor que ainda não existe?
