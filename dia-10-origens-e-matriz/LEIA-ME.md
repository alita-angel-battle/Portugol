# Dia 10 · De onde vieram e matriz de reservas

> **Parte do site:** página 6, Painel da dona: "De onde vieram" e "Reservas da semana".
> São **dois programas curtos**. Se pesar, faça a parte A em um dia e a parte B em outro.
> Gabaritos: [`gabarito/parte_a_origens.por`](gabarito/parte_a_origens.por) e [`gabarito/parte_b_matriz_reservas.por`](gabarito/parte_b_matriz_reservas.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
- **Parte A:** contagem de ocorrências em vetor (Módulo 12).
- **Parte B:** matriz, laço dentro de laço, soma por linha e por coluna (Módulo 13).

Nada novo.

## 2. Regras do site
- O painel mostra quantos membros vieram de cada origem e qual é a mais comum.
- As reservas da semana aparecem por dia e por produto.
- No exemplo do painel, a reserva não retirada também entra no total do dia.

## 3. Análise IPO

| Parte | Entradas | Processamento | Saídas |
|---|---|---|---|
| A | código da origem, 1 a 5; 0 encerra | `contagem[codigo - 1]++`; achar o maior | contagem por origem, total e origem mais comum |
| B | produto 1 a 3 (0 encerra), dia 1 a 7, quantidade | somar em `reservas[produto - 1][dia - 1]`; somar linhas e colunas | tabela com totais e dia mais cheio |

## 4. Requisitos

### Parte A
1. Criar os vetores `origens` e `contagem`, com a contagem zerada em um laço.
2. Ler códigos até 0. Fora de 1 a 5, mostrar `Origem inválida.`
3. Mostrar as cinco contagens, o total e a origem mais comum. No empate, vale a primeira da lista.
4. Sem nenhum código, mostrar `Nenhum membro ainda.`

### Parte B
1. Criar `reservas[PRODUTOS][DIAS]`, com 3 produtos nas linhas e 7 dias nas colunas, e zerar tudo.
2. Usar 1 para domingo e 7 para sábado, a mesma ordem da biblioteca Calendario.
3. Produto, dia ou quantidade fora da faixa mostra `Reserva inválida.`
4. Mostrar a tabela com `\t`, o total de cada produto no fim da linha e o total de cada dia embaixo.
5. Mostrar o dia mais cheio, ou `Nenhuma reserva na semana.`

## 5. Testes

| Teste | Entrada | Resultado esperado |
|---|---|---|
| A01 | 1, 3, 2, 4, 1, 0 (os 5 membros do painel) | Feira 2, Senai 1, Instagram 1, Indicação 1, Outro 0, total 5, mais comum Feira |
| A02 (limite) | 0 | `Nenhum membro ainda.` |
| A03 (limite) | 6, -1, 5, 0 | duas inválidas, Outro 1 |
| A04 | 1, 5, 0 | empate: Feira |
| B01 | as reservas da tabela abaixo | quarta 7, sábado 13, total 20, mais cheio sábado |
| B02 (limite) | 0 | tabela zerada e `Nenhuma reserva na semana.` |
| B03 (limite) | dia 0, dia 8 e quantidade 0 | três vezes `Reserva inválida.` |
| B04 (limite) | torta, domingo, 1; cookie, sábado, 1 | primeira e última células com 1, total 2 |

Dados do B01, como produto / dia / quantidade: 1/4/2, 2/4/1, 1/4/3, 3/7/1, 2/7/1, 1/7/4, 1/7/2, 3/7/2, 2/4/1, 1/7/3. O resultado:

| Produto | Dom | Seg | Ter | Qua | Qui | Sex | Sáb | Total |
|---|---|---|---|---|---|---|---|---|
| Torta | 0 | 0 | 0 | 5 | 0 | 0 | 9 | 14 |
| Bolo | 0 | 0 | 0 | 2 | 0 | 0 | 1 | 3 |
| Cookie | 0 | 0 | 0 | 0 | 0 | 0 | 3 | 3 |
| **Dia** | 0 | 0 | 0 | 7 | 0 | 0 | 13 | **20** |

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa do A01, com uma coluna por posição de `contagem`.
2. Desenhe a matriz 3 × 7 e preencha à mão as três primeiras reservas do B01.
3. Que posição guarda os cookies de sábado? E os bolos de quarta?
4. Escreva só os laços que somam **uma coluna**. Qual índice fica parado?

## 7. 🐰 Desafio
Mostrar, para cada produto, o dia em que ele mais vende. Produto sem reserva mostra `sem vendas`.

## 8. Aquecimento
- **Parte A:** contar ocorrências em vetor: fazer com `para` e comparar com a versão recursiva.
- **Parte B:** refazer a soma por linha e por coluna da lista de matrizes.

## 9. ⚠️ Pegadinhas
- Esquecer o `- 1`: o código 5 sai do vetor e a origem 1 nunca é contada.
- Trocar linha por coluna.
- Não zerar a soma a cada linha ou coluna.
- Usar o mesmo laço para somar linhas e colunas sem inverter a ordem.

## 10. 🔌 Ponte para a API
1. No banco, as reservas ficam uma por linha, não em matriz. Que consulta com `GROUP BY` gera essa tabela?
2. O cadastro e o painel usam listas de origem diferentes. São duas colunas ou uma lista única?
