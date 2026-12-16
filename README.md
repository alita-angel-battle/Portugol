# 🐰 Coelho Café em Portugol

Diário de estudos de lógica de programação.

A ideia é construir, **um pedacinho por dia**, a lógica do site do **Coelho Café**: o Coelho Club, as reservas, as encomendas de festa, a trilha de patinhas e o painel da dona.
Aqui o objetivo **não é ter um programa bonito funcionando**. O objetivo é **dominar a lógica**, porque é ela que depois vai virar a API do site.

> ℹ️ Este repositório é **treino extra**, feito com apoio de IA. As atividades e entregas do curso são feitas por mim, sem IA, como o curso pede.

## Como eu estudo

1. Leio o `LEIA-ME.md` do dia.
2. **Escrevo à mão no caderno**: a análise IPO, o código, o teste de mesa e os exercícios.
3. Só depois digito no **Portugol Studio** para testar.
4. Salvo aqui no GitHub e marco o dia como feito ✅.

## Roteiro

A ordem segue a do curso: condicionais → laços → vetores → funções. Assim cada dia revisa um conteúdo já visto, sem saltos.

| Dia | Parte do site | Lógica que eu treino | Na API isso vira… | Feito |
|---|---|---|---|---|
| 01 | [Login do painel da dona, Nível 1](dia-01-login-painel/) | variáveis, `faca...enquanto` | rota de login da dona | ⬜ |
| 02 | [Cadastro no Club: nome e WhatsApp obrigatórios](dia-02-cadastro-club/) | `se...senao`, campo vazio | validar campos obrigatórios | ⬜ |
| 03 | ["Como conheceu?" + "Outro" (até 40 letras) + consentimento LGPD](dia-03-origem-consentimento/) | `e`, `ou`, `nao`; novidades: `const` e Texto | validar origem e consentimento | ⬜ |
| 04 | [Menu inicial: Club, Reservar, Festa, Painel](dia-04-menu-inicial/) | `escolha...caso` | as rotas principais do site | ⬜ |
| 05 | [Produto esgotado no dia](dia-05-produto-esgotado/) | cálculo e condição: saldo = lote − reservas | checar o lote do dia | ⬜ |
| 06 | [Trilha de patinhas: prêmio na 10ª, começa a próxima trilha](dia-06-trilha-patinhas/) | contadores | tabela `trilhas` | ⬜ |
| 07 | [Cardápio com produtos e preços](dia-07-cardapio/) | `para` e vetores | tabela `produtos` | ⬜ |
| 08 | [Carrinho: quantidades e total](dia-08-carrinho/) | acumuladores com vetor | calcular o total no servidor | ⬜ |
| 09 | [Guardar vários membros sem repetir o número](dia-09-membros-sem-repetir/) | busca linear | tabela `membros`, evitar duplicado | ⬜ |
| 10 | ["De onde vieram": contar as origens + matriz de reservas (produtos × dias da semana)](dia-10-origens-e-matriz/) | contagem em vetor, matrizes | contar `origens`, relatório semanal | ⬜ |
| 11 | Organizar em funções + [Login, Nível 2](dia-11-login-nivel-2/) | funções e procedimentos, recursividade | hash, bloqueio, log de auditoria | ⬜ |
| 12 | [Validar WhatsApp: DDD + 8 (fixo) ou DDD + 9 (celular)](dia-12-validar-whatsapp/) | função + biblioteca Texto | regra do número | ⬜ |
| 13 | [Prazo de reserva encerrado](dia-13-prazo-reserva/) | função + biblioteca Calendario | prazo validado no servidor | ⬜ |
| 14 | [Encomenda de festa com antecedência mínima](dia-14-encomenda-festa/) | função + biblioteca Calendario | tabela `encomendas` | ⬜ |
| 15 | [Ponto de retirada mais perto, por **bairro e CEP de Vitória**](dia-15-ponto-retirada/) | vetores paralelos | ordenar `pontos_de_venda` | ⬜ |
| 16 | [Resumo + mensagem pronta do WhatsApp com código](dia-16-resumo-reserva/) | juntar textos, `Util.sorteia` | criar reserva + gerar código | ⬜ |
| 17 | Painel: marcar "pago + retirado" + [Login, Nível 3](dia-17-login-nivel-3/) | estados + vetores paralelos | cadastro, confirmação por e-mail, recuperação de senha | ⬜ |
| 18 | Juntar tudo e preparar a apresentação | revisão | 🎉 | ⬜ |

Os Dias 11 e 17 são os mais longos. Se pesar, faço o Nível 2 e cada parte do Nível 3 (3A, 3B, 3C, 3D) em dias próprios.

## Aquecimentos com os exercícios do curso

Antes de alguns dias, refaço um exercício que já fiz no curso:

| Antes de | Exercício | O que fazer |
|---|---|---|
| Dia 01 | Algoritmo 3 da AVP1 | Refazer do zero com `faca...enquanto` |
| Dia 01, desafio | Jogo de adivinhação | Achar onde o jogo controla as 4 tentativas e fazer o teste de mesa |
| Dia 02 | Algoritmo 1 da prova (limites de 5 e 20 kg) | Testar os valores de limite antes de validar campos |
| Dia 06 | Meta de peças | Separar o que é contador e o que é acumulador |
| Dia 07 | Muda Brasil | Reescrever com `const` no lugar do número fixo |
| Dia 08 | Exercício 8 (5% de desconto) | Aplicar o desconto ao total do carrinho |
| Dia 09 | Exercício de busca com número sorteado | Trocar o número sorteado pelo WhatsApp do membro |
| Dia 10 | Recursividade, exercício 9 (contar ocorrências) | Contar com `para` e comparar com a versão recursiva |
| Dia 11 | Lista, exercício 5 | Achar o erro: o relatório mostra o maior valor no lugar da média |
| Dia 11, Nível 2 | Função `autenticar` da AVP2 | Comparar: lá sem parâmetros; no Nível 2, usuário e senha entram por parâmetro |
| Dia 11, Nível 2 | Recursividade, exercício 4 (potência) | Relembrar a potência antes de escrever `potenciaDe2` |
| Dia 17, Nível 3 | Função `alterarSenha` da AVP2 | É a base da redefinição: confirmar a senha e recusar se for diferente |

## Convenções do código

- Funções e variáveis em **camelCase** (`gerarHash`, `totalUsuarios`); constantes em **MAIÚSCULAS** (`MAX_TENTATIVAS`).
- Um comentário acima de cada função: `// Função responsável por…`
- Parênteses em cada parte das condições compostas: `enquanto ((nao autenticado) e (nao travado))`.
- Chaves em linha própria e toda mensagem terminando com `\n`.

## Decisões do site em aberto

O site ainda não define estes pontos (ou traz duas versões). Os exercícios usam um valor de exemplo, que eu troco quando decidir:

| Tema | O que o site mostra | O que os exercícios usam |
|---|---|---|
| Horário da feira | a home diz 5h30 às 12h; as telas de reserva dizem 18h às 20h | 18h às 20h |
| Prazo da reserva | `[PRAZO]`, sem valor | 16:30, incluído |
| Antecedência da encomenda | "antecedência mínima", sem número | 3 dias |
| Saldo do dia | lote − confirmadas e pendentes | desconta também as retiradas (Dia 05) |
| Patinhas 11 e 12 | aparecem na tela da Trilha 1, depois do prêmio | a 11ª é a 1ª da Trilha 2 |
| Origens | o cadastro usa Feira, Senai, Instagram, Indicação e Outro; o painel conta Site, Feira, iFood e Indicação | só a lista do cadastro |
| Data da festa | campo dd/mm, sem ano | pede o ano |
| Texto do "Outro" | até 40 caracteres, sem dizer se é obrigatório | obrigatório, de 1 a 40 |

## O que é simulado

O Portugol roda numa janela de texto, então algumas coisas do site viram versões simples:

- **Localização** → a pessoa digita o **bairro** e o **CEP** (só a cidade de Vitória, ES).
- **WhatsApp e e-mail** → a mensagem aparece escrita na tela ou numa "caixa de entrada" dentro do programa.
- **QR code** → o programa pergunta de onde a pessoa veio (feira, etiqueta…).
- **Banco de dados** → vetores que guardam os dados enquanto o programa está aberto.
