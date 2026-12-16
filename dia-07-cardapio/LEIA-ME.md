# Dia 07 · Cardápio

> **Parte do site:** página 3, Reserva, lista de produtos.
> Gabarito: [`gabarito/cardapio.por`](gabarito/cardapio.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
`para` (Módulo 10), vetores, maior e menor valor (Módulo 11) e o primeiro contato com vetores paralelos (Módulo 12). Nada novo.

Lembrete: o vetor pode nascer preenchido.
```
real precos[3] = {15.0, 12.0, 12.0}
```

## 2. Regras do site
- Torta salgada R$ 15, bolo de chocolate (pedaço) R$ 12, cookie R$ 12.
- Bolo de paçoca aparece como **"Em breve"** e não pode ser pedido.
- O back-end lista só os produtos **ativos** para venda.

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| vetores no código: `nomes`, `precos`, `ativos` | percorrer com `para`; contar ativos, somar preços, achar o mais caro e o mais barato | cardápio numerado e resumo |

## 4. Requisitos
1. Criar `const inteiro TOTAL_PRODUTOS = 4` e usá-la nos vetores e nos laços.
2. Guardar nome (`cadeia`), preço (`real`) e situação (`logico`) em três vetores.
3. Listar de 1 a 4: ativo mostra o preço; inativo mostra `Em breve`.
4. Contar os ativos e calcular o preço médio **só deles**.
5. Mostrar o nome do mais caro e do mais barato entre os ativos. No empate, vale o primeiro.
6. Sem ativos, mostrar `Nenhum produto disponível.` e não calcular a média.

## 5. Testes
Mude os dados nos vetores para cada teste.

| Teste | Dados | Resultado esperado |
|---|---|---|
| 01 | os do site | 3 ativos, mais caro torta, mais barato bolo de chocolate, média 13.0 |
| 02 (limite) | nenhum ativo | `Nenhum produto disponível.` |
| 03 (limite) | paçoca ativa por 10.0 | 4 ativos, mais barato na última posição, média 12.25 |
| 04 (limite) | torta por 9.0 | mais barato na primeira posição, mais caro bolo de chocolate, média 11.0 |

O Portugol mostra `R$ 15.0`. Está certo; o formato com vírgula fica para o site.

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa do teste 01: uma linha por volta, com `i`, `ativos[i]`, `precos[i]`, `soma` e posição do menor.
2. Desenhe os três vetores lado a lado. O que a posição 2 conta sobre um produto?
3. Quais são o primeiro e o último índice de um vetor com 4 posições?
4. Troque o 4 fixo por uma constante em um exercício seu de vetores.

## 7. 🐰 Desafio
Mostrar o cardápio do mais barato para o mais caro com **bubble sort**, trocando a mesma posição nos três vetores.

## 8. Aquecimento
Altura das mudas na estufa: reescrever com `const` no lugar do 8.

## 9. ⚠️ Pegadinhas
- Usar `i <= TOTAL_PRODUTOS` e sair do vetor.
- Começar o menor em `precos[0]` sem conferir se o produto está ativo, ou deixar o preço 0 do "Em breve" vencer.
- Dividir por `TOTAL_PRODUTOS` no lugar da quantidade de ativos.
- Mostrar o índice 0 para a cliente. Na tela, use `i + 1`.

## 10. 🔌 Ponte para a API
1. Os três vetores viram a tabela `produtos`. Quais são as colunas e os tipos?
2. `GET /produtos` deve devolver o "Em breve"? Como o site saberia a diferença?
