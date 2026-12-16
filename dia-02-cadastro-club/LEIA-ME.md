# Dia 02 · Cadastro no Coelho Club

> **Parte do site:** página 2, Coelho Club, formulário "Quero fazer parte".
> Gabarito: [`gabarito/cadastro_club.por`](gabarito/cadastro_club.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
`se...senao` (Módulo 8), leitura de `cadeia` (Módulo 5) e contador (Módulo 9). Nada novo.

## 2. Regras do site
- Nome e WhatsApp são **obrigatórios**. A origem, também obrigatória, fica para o Dia 03.
- Cada campo vazio tem a **sua** mensagem, e o topo da tela diz quantos faltaram.
- Com erro, **nenhum dado é salvo**.

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| `nome`, `whatsapp` | conferir cada campo e contar os vazios | mensagem por campo, total de vazios ou cadastro recebido |

## 4. Requisitos
1. Ler `nome` e `whatsapp` como `cadeia`.
2. Nome vazio mostra `Escreve seu nome aqui.`
3. WhatsApp vazio mostra `Precisamos do seu WhatsApp.`
4. Se os dois estiverem vazios, **as duas** mensagens aparecem.
5. Contar em `camposVazios` e mostrar `Faltou preencher 1 campo. Nada foi salvo.` ou `Faltou preencher 2 campos. Nada foi salvo.`
6. Sem campos vazios, mostrar `Cadastro recebido, Maria!` com o nome digitado.

## 5. Testes

| Teste | Entrada (nome / WhatsApp) | Resultado esperado |
|---|---|---|
| 01 | `Maria` / `27900000000` | `Cadastro recebido, Maria!` |
| 02 | vazio / `27900000000` | mensagem do nome + `Faltou preencher 1 campo…` |
| 03 | `Maria` / vazio | mensagem do WhatsApp + `Faltou preencher 1 campo…` |
| 04 | vazio / vazio | as duas mensagens + `Faltou preencher 2 campos…` |
| 05 (limite) | `M` / `2` | `Cadastro recebido`: um caractere já não é vazio |
| 06 (limite) | um espaço / `27900000000` | `Cadastro recebido`. É uma **falha conhecida**: espaço não é vazio |

*"Vazio" = só apertar Enter. Os telefones dos testes são fictícios.*

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa dos testes 02 e 04, com as colunas `nome`, `whatsapp`, `camposVazios` e `tela`.
2. Verdadeiro ou falso: `"" == ""`, `" " == ""`, `"Maria" != ""`.
3. Troque o segundo `se` por `senao se`. O que muda no teste 04?
4. Por que o WhatsApp é `cadeia` e não `inteiro`?

## 7. 🐰 Desafio
Repetir o formulário com `faca...enquanto` até os dois campos estarem preenchidos.

## 8. Aquecimento
Frete por peso: testar 5 kg e 20 kg, os valores exatos em que o preço muda.

## 9. ⚠️ Pegadinhas
- Usar `=` no lugar de `==` na condição.
- Usar `senao se` para checagens independentes: o segundo erro some.
- Esquecer de iniciar `camposVazios` com 0.
- Guardar telefone em `inteiro`: 11 dígitos não cabem no tipo.

## 10. 🔌 Ponte para a API
1. O navegador já validou os campos. Por que o servidor precisa validar de novo?
2. Como seria a resposta de `POST /membros` com dois campos vazios: um erro por vez ou a lista inteira?
