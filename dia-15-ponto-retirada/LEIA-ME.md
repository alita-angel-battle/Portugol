# Dia 15 · Ponto de retirada por bairro e CEP

> **Parte do site:** página 3, Reserva: a lista de locais de retirada, do mais perto ao mais longe.
> A localização é **simulada** por CEP e bairro, só em Vitória (ES).
> Gabarito: [`gabarito/ponto_retirada.por`](gabarito/ponto_retirada.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
Vetores paralelos, busca linear e bubble sort (Módulo 12), matriz (Módulo 13) e vetor como parâmetro (Módulo 14).
Usa a Texto do Dia 12, mais `tx.caixa_baixa`. Nada novo.

## 2. Regras do site
- Os locais aparecem do mais perto para o mais longe.
- Pontos: Feira de Santo Antônio (quarta e sábado), Quadra da Novo Império (quinta a domingo à noite) e o ponto de venda atual, ainda sem endereço.
- No exercício, a localização vem do CEP e do bairro, só em Vitória.

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| CEP, bairro | validar o CEP; achar o bairro; descobrir a região; ordenar os pontos pelo grau de distância | pontos em ordem, CEP de fora ou bairro não encontrado |

### CEP de Vitória
A faixa da cidade vai de **29000-001 a 29099-999**. Sem o traço, a regra vira três conferências: 8 dígitos, os três primeiros iguais a `290` e diferente de `29000000`. Não precisa converter para número.

### Tabela bairro → região
Dois vetores na mesma ordem: `bairros`, em minúsculas, e `regioes`, com o código. Comece com 10 bairros e complete depois.

| Código | Região | Bairro para começar | Outros bairros da região |
|---|---|---|---|
| 0 | Centro | centro | Vila Rubim, Parque Moscoso, Forte São João |
| 1 | Santo Antônio | santo antônio, caratoíra | Bela Vista, Grande Vitória, Inhanguetá |
| 2 | Jucutuquara | jucutuquara | Bento Ferreira, Consolação, Fradinhos |
| 3 | Maruípe | maruípe | Itararé, Tabuazeiro, Santa Martha |
| 4 | Praia do Canto | praia do canto | Santa Lúcia, Enseada do Suá, Barro Vermelho |
| 5 | Goiabeiras | goiabeiras | Maria Ortiz, República, Jabour |
| 6 | São Pedro | são pedro | Nova Palestina, Resistência, Santo André |
| 7 | Jardim Camburi | jardim camburi | Bairro de Fátima |
| 8 | Jardim da Penha | jardim da penha | (confirmar) |

> Os bairros vêm da wiki do OpenStreetMap, que usa uma divisão em 8 regiões, com Jardim da Penha junto de Goiabeiras. Aqui ele é uma região própria, a nona. Antes de levar para o site, confira a lista atual na Prefeitura de Vitória.

### Matriz de graus
Cada linha é uma região e cada coluna, um ponto: **0** é a mesma região, **1** é perto, **2** é longe. Os valores são exemplos, não medidas. Ajuste pelo que você conhece da cidade.

| Região | Ponto de teste (Jardim da Penha) | Feira | Quadra |
|---|---|---|---|
| 0 Centro | 2 | 1 | 1 |
| 1 Santo Antônio | 2 | 0 | 0 |
| 2 Jucutuquara | 2 | 2 | 2 |
| 3 Maruípe | 1 | 2 | 2 |
| 4 Praia do Canto | 1 | 2 | 2 |
| 5 Goiabeiras | 1 | 2 | 2 |
| 6 São Pedro | 2 | 1 | 1 |
| 7 Jardim Camburi | 1 | 2 | 2 |
| 8 Jardim da Penha | 0 | 2 | 2 |

O ponto de teste é **inventado**. A feira e a quadra ficam na região de Santo Antônio, então sempre empatam. Sem um terceiro ponto em outra região, a ordenação não teria o que ordenar.

## 4. Requisitos
Seis funções, contando `inicio`:

```
funcao cadeia limparCep(cadeia cep)
funcao logico cepDeVitoria(cadeia cep)
funcao inteiro buscarBairro(cadeia bairro)          // -1 = não achou
funcao ordenarPontos(inteiro regiao, inteiro ordem[])
funcao mostrarPontos(inteiro regiao, inteiro ordem[])
```

1. Aceitar o CEP com ou sem traço.
2. CEP fora da regra mostra `Esse CEP não é de Vitória.` e encerra.
3. Passar o bairro para minúsculas antes de buscar. Se não achar, mostrar `Bairro não encontrado.`
4. Ordenar com bubble sort o vetor `ordem`, que guarda as **posições** dos pontos. Os nomes não mudam de lugar.
5. No empate, manter a ordem da tabela.
6. Mostrar os pontos numerados com o grau, por exemplo `1. Feira de Santo Antônio (grau 0)`.

## 5. Testes

| Teste | CEP / bairro | Resultado esperado |
|---|---|---|
| 01 (limite) | 29000-000 | não é de Vitória |
| 02 (limite) | 29000-001 / Centro | Feira (1), Quadra (1), Teste (2) |
| 03 (limite) | 29099-999 / Centro | igual ao teste 02 |
| 04 (limite) | 29100-000 e 28999-999 | não é de Vitória |
| 05 (limite) | 2900-001 (7 dígitos) e 29O00-001 (letra O) | não é de Vitória |
| 06 | 29026-015 / Santo Antônio | Feira (0), Quadra (0), Teste (2) |
| 07 | 29060-140 / JARDIM DA PENHA | Teste (0), Feira (2), Quadra (2) |
| 08 | 29040-001 / Jucutuquara | todos com grau 2, na ordem da tabela |
| 09 | 29010-420 / Santo Antonio, sem acento | `Bairro não encontrado.` É uma falha conhecida (veja o desafio) |

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa da ordenação no teste 06: cada comparação e cada troca de `ordem`.
2. Ache na matriz o grau entre Maruípe e a quadra. Que índices você usou?
3. No bubble sort, troque `>` por `>=`. O que acontece com os empates?
4. Acrescente três bairros. O que precisa mudar além dos dois vetores?

## 7. 🐰 Desafio
Escrever `tirarAcentos`, com `tx.substituir`, e usá-la dos dois lados da comparação para o teste 09 passar.

## 8. Aquecimento
Vetores paralelos de nomes e notas: mostrar o nome de quem tirou a maior nota.

## 9. ⚠️ Pegadinhas
- Esquecer um item em um dos vetores e desalinhar tudo a partir dali.
- Ordenar os nomes sem ordenar os graus junto. O vetor `ordem` evita isso.
- Ir até `TOTAL_PONTOS` no laço interno e comparar com uma posição que não existe.
- Aceitar o CEP só pelos três primeiros dígitos, sem conferir o tamanho.

## 10. 🔌 Ponte para a API
1. No site, a distância virá da posição no mapa. O que a tabela `pontos_de_venda` precisa guardar para esse cálculo?
2. A nota do site diz que a localização do aparelho não precisa ser salva. E o CEP e o bairro, precisam?
