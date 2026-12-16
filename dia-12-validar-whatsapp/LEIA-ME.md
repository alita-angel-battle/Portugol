# Dia 12 · Validar WhatsApp

> **Parte do site:** página 2, Coelho Club: o campo WhatsApp do cadastro.
> A partir de hoje o código **se divide em funções**. Cada função faz uma coisa só.
> Gabarito: [`gabarito/validar_whatsapp.por`](gabarito/validar_whatsapp.por). Só abra depois de tentar.

## 1. O que eu revisito hoje
Funções, parâmetros e retorno (Módulo 14) e o laço `para`.

### Novidades
Três funções da biblioteca Texto, já vistas no Dia 11:

```
inclua biblioteca Texto --> tx
tx.substituir("27-30", "-", "")        // "2730"
tx.extrair_subtexto("2730", 0, 2)      // "27"
tx.posicao_texto("x", "0123456789", 0) // -1: não achou
```

Em `posicao_texto` vem **primeiro o que procurar**, depois onde procurar.

## 2. Regras do site
- Fixo: DDD + 8 dígitos, 10 no total. Celular: DDD + 9 dígitos, 11 no total.
- Fixo é aceito, desde que tenha WhatsApp.
- A mensagem de erro é `Número incompleto: DDD + 8 dígitos (fixo) ou 9 (celular).`

## 3. Análise IPO

| Entradas | Processamento | Saídas |
|---|---|---|
| número digitado, com ou sem máscara | tirar espaço, parênteses e traço; conferir se só há dígitos; contar | fixo válido, celular válido (com o número limpo) ou erro |

## 4. Requisitos
Cinco funções, contando `inicio`:

```
funcao cadeia limparNumero(cadeia texto)
funcao logico soTemDigitos(cadeia texto)
funcao inteiro tipoNumero(cadeia numero)
funcao mostrarResultado(inteiro tipo, cadeia numero)
```

1. `limparNumero` tira só espaço, `(`, `)` e `-`.
2. `soTemDigitos` devolve `falso` se achar qualquer outro caractere.
3. `tipoNumero` devolve `TIPO_INVALIDO`, `TIPO_FIXO` ou `TIPO_CELULAR`, que são constantes.
4. 10 dígitos é fixo, 11 é celular, e o resto é inválido.
5. O resultado mostra o número limpo, que é o que será guardado.

## 5. Testes

| Teste | Entrada | Resultado esperado |
|---|---|---|
| 01 | `27 9999` | Número incompleto (exemplo do site) |
| 02 (limite) | `279900000` (9 dígitos) | Número incompleto |
| 03 (limite) | `(27) 3000-0000` (10) | `Fixo válido: 2730000000` |
| 04 (limite) | `(27) 9 0000-0000` (11) | `Celular válido: 27900000000` |
| 05 | `27900000000` | o mesmo número do teste 04 |
| 06 (limite) | `279000000000` (12) | Número incompleto |
| 07 | `27 9 0000-000O`, com a letra O | Número incompleto |
| 08 | vazio (só Enter) | Número incompleto |
| 09 | `+55 27 90000-0000` | Número incompleto, porque o `+` não é removido |

## 6. ✍️ Exercícios para o caderno
1. Teste de mesa de `limparNumero` com `(27) 9 0000-0000`: uma linha por troca.
2. Teste de mesa de `soTemDigitos` com `27O`. Em que volta a função termina?
3. Classifique em função ou procedimento: `limparNumero`, `tipoNumero`, `mostrarResultado`.
4. Por que guardar sempre o número limpo? Relacione com o teste 05 do Dia 09.

## 7. 🐰 Desafio
Escrever `mascarar(numero)`, que mostra `(27) 9 •••• -0000`, como na lista de membros do painel.

## 8. Aquecimento
Função que devolve o maior de dois valores: marcar parâmetro, argumento e retorno.

## 9. ⚠️ Pegadinhas
- Esquecer o `retorne` no fim: a função precisa devolver algo em todos os caminhos.
- Pôr `retorne verdadeiro` dentro do laço e conferir só o primeiro caractere.
- Trocar a ordem em `posicao_texto`: primeiro o que procurar, depois onde.
- Apagar qualquer símbolo e aceitar número com letra no meio.

## 10. 🔌 Ponte para a API
1. A coluna do WhatsApp deve ser texto ou número no banco? Com ou sem o 55?
2. Contar dígitos prova que o WhatsApp existe? O que o código de 6 números da área de membros confirma?
