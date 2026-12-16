# Dia 06 · Trilha de patinhas

> **Parte do site:** página 5, Cartão fidelidade (trilha de patinhas).
> Gabarito: [`gabarito/trilha_patinhas.por`](gabarito/trilha_patinhas.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
Contadores e `faca...enquanto` (Módulo 9), divisão inteira e resto `%` (Módulo 6). Nada novo; usa a `const` do Dia 03.

## 2. Regras do site
- **+1 patinha** só quando o pedido está **pago e retirado**.
- Na **10ª** patinha, a próxima torta é por conta do coelho.
- A trilha **nunca zera**: depois do prêmio começa a Trilha 2.

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| patinhas que já tem; para cada pedido, pago e retirado (S/N); continuar (S/N) | somar 1 se as duas respostas forem sim; calcular trilha e posição; conferir o prêmio | aviso de patinha ou não, prêmio e resumo da trilha |

As duas contas do dia, **sem zerar o contador**:
```
trilha  = patinhas / PATINHAS_PREMIO + 1
posicao = patinhas % PATINHAS_PREMIO
```

## 4. Requisitos
1. Criar `const inteiro PATINHAS_PREMIO = 10`.
2. Ler quantas patinhas a pessoa já tem.
3. Para cada pedido, ler pago e retirado, aceitando maiúscula e minúscula.
4. Com as duas respostas sim, somar 1 e mostrar `+1 patinha!`; senão, `Ainda não vale patinha.`
5. **Só** quando a patinha nova completar um múltiplo de 10, mostrar `Sua próxima torta é por conta do coelho!`
6. Depois de cada pedido, mostrar total, trilha, posição e quantas faltam. Por exemplo: `Patinhas: 11 · Trilha 2 · posição 1 · faltam 9 para o prêmio.`
7. Perguntar `Outro pedido? (S/N)` e repetir enquanto for sim.

## 5. Testes

| Teste | Patinhas e pedidos (pago/retirado) | Resultado esperado |
|---|---|---|
| 01 | 4; N/S | continua 4, faltam 6 |
| 02 (limite) | 9; S/N | continua 9, sem prêmio |
| 03 (limite) | 9; S/S | 10, prêmio, Trilha 2, posição 0, faltam 10 |
| 04 (limite) | 10; S/S | 11, Trilha 2, posição 1, sem prêmio |
| 05 (limite) | 19; S/S | 20, segundo prêmio, Trilha 3 |
| 06 (limite) | 0; S/S | 1, Trilha 1, faltam 9 |
| 07 | 8; S/S, S/N, S/S, s/s | 9, 9, 10 com prêmio, 11 |

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa do teste 07, com as colunas `pago`, `retirado`, `patinhas`, `trilha`, `posicao` e prêmio.
2. Calcule `trilha` e `posicao` para 0, 9, 10, 11, 20 e 25 patinhas.
3. Contador ou acumulador: classifique patinhas, total em reais e número de pedidos.
4. Se a conferência do prêmio ficar **fora** do `se` da patinha, o que acontece com quem tem 10 patinhas e faz um pedido não pago?

## 7. 🐰 Desafio
No fim, mostrar quantos pedidos não valeram patinha e o motivo: falta pagar, falta retirar ou faltam os dois.

## 8. Aquecimento
Meta de produção das máquinas: marcar no código quem é contador e quem é acumulador.

## 9. ⚠️ Pegadinhas
- Trocar `e` por `ou`: pagar sem retirar passaria a valer patinha.
- Zerar `patinhas` no prêmio. O total continua; só a posição recomeça.
- Usar `patinhas == 10` e nunca premiar a 20ª.
- Fazer `patinhas % 10 == 0` com 0 patinhas: dá verdadeiro.

## 10. 🔌 Ponte para a API
1. A dona clica duas vezes em "retirada". Como o servidor garante **uma** patinha só por reserva?
2. A tabela `trilhas` guarda o total de patinhas, a posição ou os dois? O que se calcula e o que se grava?
