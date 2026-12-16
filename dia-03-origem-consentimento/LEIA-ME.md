# Dia 03 · Origem e consentimento

> **Parte do site:** página 2, Coelho Club, campos "Como conheceu?" e autorização (LGPD).
> Gabarito: [`gabarito/origem_consentimento.por`](gabarito/origem_consentimento.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
`e`, `ou`, `nao` (Módulo 7) e condições compostas (Módulo 8).

### 🆕 Novidades: `const` e a biblioteca Texto
**Constante:** um valor que não muda durante o programa. Fica no topo, fora das funções, em MAIÚSCULAS.
**Biblioteca Texto:** funções prontas para cadeias. É preciso incluir a biblioteca no topo do programa.
```
inclua biblioteca Texto --> tx
const inteiro MAX_OUTRO = 40
inteiro tamanho = tx.numero_caracteres("feira")   // 5
```

## 2. Regras do site
- "Como conheceu?" é **obrigatório**: Feira, Senai, Instagram, Indicação ou Outro.
- "Outro" abre um texto de **até 40 caracteres**, com contador, como `21/40`.
- O **consentimento** é obrigatório (LGPD). Sem ele, nada é salvo.

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| `origem` (1 a 5), `origemOutro` se for 5, `consentimento` (S/N) | conferir a faixa, o tamanho do texto e a autorização; juntar as três respostas | uma mensagem por erro, ou `Origem e consentimento aceitos!` |

## 4. Requisitos
1. Mostrar as 5 opções numeradas e ler `origem`.
2. Fora de 1 a 5, mostrar `Escolhe uma opção.` e **seguir** para o consentimento.
3. Só para a opção 5, ler `origemOutro` e mostrar o contador, como `21/40`.
4. Texto vazio mostra `Escreve como você conheceu.` Acima de `MAX_OUTRO`, mostra `Passou do limite de 40 caracteres.`
5. Aceitar `S` ou `s`. Qualquer outra letra mostra `Marca aqui pra gente poder te mandar mensagens.`
6. Guardar cada conferência em uma variável `logico`: `origemValida`, `outroValido`, `autorizou`.
7. Com as três verdadeiras, mostrar `Origem e consentimento aceitos!`; senão, `Nada foi salvo.`

## 5. Testes

| Teste | Entrada | Resultado esperado |
|---|---|---|
| 01 | `1` / `S` | aceito |
| 02 (limite) | `0` / `S` e `6` / `S` | `Escolhe uma opção.` e nada salvo |
| 03 | `5` / `Vi no grupo do bairro` / `S` | `21/40` e aceito |
| 04 (limite) | `5` / `Uma vizinha levou uma torta no domingo!!` / `S` | `40/40` e aceito |
| 05 (limite) | o mesmo texto com mais um `!` / `S` | `41/40`, passou do limite, nada salvo |
| 06 (limite) | `5` / vazio / `S` | `0/40`, pede o texto, nada salvo |
| 07 | `2` / `N` | pede a autorização, nada salvo |
| 08 | `0` / `N` | as duas mensagens de erro |
| 09 | `5` / `x` / `s` | `1/40` e aceito |

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa dos testes 04, 05 e 08, com uma coluna para cada variável `logico`.
2. Monte a tabela-verdade de `origemValida e outroValido e autorizou` (8 linhas).
3. Qual valor `outroValido` precisa ter quando a opção **não** é 5? Por quê?
4. Reescreva `nao ((origem >= 1) e (origem <= 5))` sem usar `nao`.

## 7. 🐰 Desafio
No fim, mostrar quantos problemas o formulário teve, sem repetir nenhuma conferência.

## 8. Aquecimento
Classificação de triângulos: reescrever a condição de existência com parênteses em cada parte.

## 9. ⚠️ Pegadinhas
- Trocar `e` por `ou` na faixa: `(origem >= 1) ou (origem <= 5)` é **sempre** verdadeiro.
- Usar `< 40` no lugar de `<= 40` e recusar o texto com 40 exatos.
- Esquecer que `S` e `s` são caracteres diferentes.
- Comparar `caracter` com aspas duplas. O certo é `'S'`.

## 10. 🔌 Ponte para a API
1. O site pede para guardar a **data** e o **texto do aviso** aceito. Que colunas a tabela `membros` precisa ter para isso?
2. Se o limite de 40 existir só no navegador, o que alguém consegue gravar chamando a API direto?
