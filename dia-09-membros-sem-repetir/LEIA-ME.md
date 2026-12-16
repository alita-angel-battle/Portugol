# Dia 09 · Membros sem repetir número

> **Parte do site:** página 2, Coelho Club: "evitar duplicado pelo número".
> Gabarito: [`gabarito/membros_sem_repetir.por`](gabarito/membros_sem_repetir.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
Busca linear e vetores paralelos (Módulo 12), `enquanto` e contador. Nada novo.

## 2. Regras do site
- O membro tem nome e WhatsApp.
- O mesmo número **não pode entrar duas vezes** no Club.

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| `nome`, `whatsapp` (só números), continuar | procurar o número nos membros já guardados; guardar se não achar | cadastro feito, número repetido, lista cheia e lista final |

## 4. Requisitos
1. Criar `const inteiro MAX_MEMBROS = 5` e os vetores `nomes` e `whatsapps`.
2. Guardar em `totalMembros` quantas posições estão ocupadas.
3. Antes de guardar, percorrer **só as posições ocupadas**. Iniciar `posicao` com -1.
4. Número repetido mostra `Esse WhatsApp já é do Coelho Club.` e não guarda.
5. Número novo é guardado e mostra `Carimbado! Você é do Coelho Club.`
6. Com 5 membros, mostrar `Lista cheia.` e encerrar sem perguntar de novo.
7. No fim, mostrar o total e os nomes, **sem os telefones**.

## 5. Testes

| Teste | Entrada | Resultado esperado |
|---|---|---|
| 01 | Maria `27900000000`, Ana `27900001234` | 2 membros |
| 02 (limite) | depois, Bia com o número da Maria | repetido: igual à **primeira** posição |
| 03 (limite) | depois, Léo com o número da Ana | repetido: igual à **última** posição ocupada |
| 04 (limite) | 5 pessoas com números diferentes | a 5ª entra, aparece `Lista cheia.` e o programa encerra |
| 05 | Maria `27900000000` e Maria `(27) 90000-0000` | os dois entram. É uma **falha conhecida**, resolvida no Dia 12 |

*Os telefones dos testes são fictícios.*

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa do teste 03, com `i`, `whatsapps[i]`, comparação e `posicao`.
2. Por que `posicao` começa em -1 e não em 0?
3. O que a busca compara se o laço for até `MAX_MEMBROS` no lugar de `totalMembros`?
4. Escreva só o trecho que conta quantos membros têm o nome "Maria".

## 7. 🐰 Desafio
Permitir a **saída** de um membro: achar o número, puxar os seguintes uma posição para trás e diminuir `totalMembros`.

## 8. Aquecimento
Busca com número sorteado: trocar o sorteio pelos números dos membros.

## 9. ⚠️ Pegadinhas
- Mostrar "não encontrado" dentro do laço, uma vez por posição.
- Aumentar `totalMembros` antes de guardar e pular a posição 0.
- Cadastrar dentro do laço de busca.
- Comparar nomes no lugar de números: duas Marias podem ser pessoas diferentes.

## 10. 🔌 Ponte para a API
1. Qual coluna de `membros` recebe **índice único**? O que a rota responde quando o número já existe?
2. A mensagem de número repetido conta a um estranho quem é do Club. Vale trocar por outra?
