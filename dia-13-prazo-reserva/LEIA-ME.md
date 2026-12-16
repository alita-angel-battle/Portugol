# Dia 13 · Prazo de reserva

> **Parte do site:** página 3, Reserva: o prazo do dia e a janela de retirada.
> Gabarito: [`gabarito/prazo_reserva.por`](gabarito/prazo_reserva.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
Funções com retorno (Módulo 14), condicionais encadeadas (Módulo 8), divisão inteira e resto (Módulo 6).

### Novidades
A biblioteca **Calendario**, que lê o relógio do computador:

```
inclua biblioteca Calendario --> cal
inteiro hora = cal.hora_atual(falso)   // falso = formato de 24 horas
inteiro minuto = cal.minuto_atual()
```

Com o relógio real, cada execução dá um resultado diferente e o teste não se repete. Por isso o programa tem a constante `MODO_TESTE`: com `verdadeiro`, ele pede a hora; com `falso`, usa a Calendario.

## 2. Regras do site
- A reserva para hoje fecha no prazo do dia.
- A hora usada é a do servidor, nunca a do celular da cliente.
- A retirada tem início e fim. Depois do fim, a reserva vira "não retirada" e o produto volta para a venda.
- Prazo 16:30 e retirada das 18h às 20h são **valores de exemplo**. O site ainda não definiu o prazo, e a home mostra outro horário para a feira (veja "Decisões do site em aberto" no README).

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| hora e minuto, digitados no modo de teste ou lidos do relógio | converter tudo em minutos: `hora * 60 + minuto`; comparar com o prazo e a janela | minutos que faltam ou prazo encerrado; situação da retirada |

A ideia central: **um horário vira um número só**. Assim 15:45 < 16:30 é uma comparação simples.

## 4. Requisitos
Seis funções, contando `inicio`:

```
funcao inteiro emMinutos(inteiro hora, inteiro minuto)
funcao inteiro obterAgora()                    // -1 se o horário for inválido
funcao logico reservaAberta(inteiro agora)
funcao cadeia situacaoRetirada(inteiro agora)
funcao cadeia formatarHora(inteiro total)      // 545 vira "09:05"
```

1. Guardar em constantes, em minutos: `PRAZO = 990`, `INICIO_RETIRADA = 1080` e `FIM_RETIRADA = 1200`.
2. Com `MODO_TESTE` verdadeiro, ler hora e minuto; com falso, usar a Calendario.
3. Fora de 0 a 23 e de 0 a 59, mostrar `Horário inválido.`
4. Até o prazo, inclusive, mostrar `Reservas abertas. Faltam X minutos.`
5. Depois, mostrar `As reservas pra hoje encerraram às 16:30. Escolha outro dia.` (com `formatarHora(PRAZO)`).
6. Mostrar a retirada: `ainda não começou.`, `pode retirar.` (18:00 e 20:00 incluídos) ou `não retirada, o produto volta pra venda.`

## 5. Testes (MODO_TESTE = verdadeiro)

| Teste | Hora | Resultado esperado |
|---|---|---|
| 01 (limite) | 16:29 | aberta, falta 1 minuto |
| 02 (limite) | 16:30 | aberta, faltam 0 minutos |
| 03 (limite) | 16:31 | encerrada às 16:30 |
| 04 | 15:45 | aberta, faltam 45 minutos |
| 05 (limite) | 17:59 e 18:00 | ainda não começou; pode retirar |
| 06 (limite) | 20:00 e 20:01 | pode retirar; não retirada |
| 07 (limite) | 0:00 e 23:59 | aberta, faltam 990; encerrada e não retirada |
| 08 (limite) | 24:00 e 10:60 | `Horário inválido.` |
| 09 | mude `PRAZO` para 545 e digite 9:06 | encerrada às `09:05`, com os dois zeros |

> Por último, troque `MODO_TESTE` para `falso` e rode no Portugol Studio: o resultado depende da hora em que você rodar.

## 6. ✍️ Exercícios para o caderno
1. Converta para minutos: 0:00, 9:05, 16:30 e 23:59. Depois faça o caminho de volta com `/` e `%`.
2. Uma colega escreveu `(hora <= 16) e (minuto <= 30)`. Teste com 15:45 e explique o erro.
3. Teste de mesa de `formatarHora` com 545 e 990.
4. Desenhe a linha do tempo do dia com prazo, início e fim da retirada.

## 7. 🐰 Desafio
Guardar prazos diferentes para quarta e sábado em vetores e escolher pelo dia da semana (1 é domingo, 7 é sábado, como `cal.dia_semana_atual()`).

## 8. Aquecimento
Frete por peso: reescrever as três faixas como uma função que devolve o valor.

## 9. ⚠️ Pegadinhas
- Comparar hora e minuto separados.
- Errar entre `<` e `<=` no minuto exato do prazo.
- Mostrar `9:5` no lugar de `09:05`.
- Testar só com o relógio real, sem conseguir repetir o mesmo teste.

## 10. 🔌 Ponte para a API
1. Servidores costumam usar o horário UTC. O que acontece com o prazo se ninguém ajustar para o horário de Vitória?
2. A cliente abriu a tela às 16:29 e enviou às 16:31. Quem decide, a tela ou o servidor? Qual é a resposta?
