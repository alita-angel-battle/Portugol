# 🐰 Coelho Café em Portugol

Diário de estudos de lógica de programação.

A ideia é construir, **um pedacinho por dia**, a lógica do site do **Coelho Café**: o Coelho Club, as reservas, as encomendas de festa, a trilha de patinhas e o painel da dona.
Aqui o objetivo **não é ter um programa bonito funcionando**. O objetivo é **dominar a lógica**, porque é ela que depois vai virar a API do site.

## Como eu estudo

1. Leio o `LEIA-ME.md` do dia.
2. **Escrevo à mão no caderno**: o código, o teste de mesa e os exercícios.
3. Só depois digito no **Portugol Studio** para testar.
4. Salvo aqui no GitHub e marco o dia como feito ✅.

## Roteiro

| Dia | Parte do site | Lógica que eu treino | Na API isso vira… | Feito |
|---|---|---|---|---|
| 01 | [Login do painel da dona](dia-01-login-painel/) + [Nível 2](dia-01-login-painel/NIVEL-2.md) + [Nível 3](dia-01-login-painel/NIVEL-3.md) | variáveis, `faca...enquanto`; hash, bloqueio progressivo, log; cadastro, e-mail, recuperação | rota de login da dona | ⬜ |
| 02 | Menu inicial: Club, Reservar, Festa, Painel | `escolha...caso` | as rotas principais do site | ⬜ |
| 03 | Cadastro no Club: nome e WhatsApp obrigatórios | `se...senao`, campo vazio | validar campos obrigatórios | ⬜ |
| 04 | Validar WhatsApp: DDD + 8 (fixo) ou DDD + 9 (celular) | contar caracteres | regra do número | ⬜ |
| 05 | "Como conheceu?" + "Outro" (até 40 letras) + consentimento LGPD | `e`, `ou`, `nao` | validar origem e consentimento | ⬜ |
| 06 | Guardar vários membros sem repetir o número | vetores, busca | tabela `membros`, evitar duplicado | ⬜ |
| 07 | Cardápio com produtos e preços | vetores + `para` | tabela `produtos` | ⬜ |
| 08 | Carrinho: quantidades e total | acumuladores | calcular o total no servidor | ⬜ |
| 09 | Produto esgotado no dia | saldo = lote − reservas | checar o lote do dia | ⬜ |
| 10 | Prazo de reserva encerrado | comparar horários | prazo validado no servidor | ⬜ |
| 11 | Ponto de retirada mais perto, por **bairro e CEP de Vitória** | validar CEP, tabela bairro → região | ordenar `pontos_de_venda` | ⬜ |
| 12 | Resumo + mensagem pronta do WhatsApp com código | juntar textos, sortear | criar reserva + gerar código | ⬜ |
| 13 | Encomenda de festa com antecedência mínima | datas e regras | tabela `encomendas` | ⬜ |
| 14 | Trilha de patinhas: prêmio na 10ª, começa a próxima trilha | contadores | tabela `trilhas` | ⬜ |
| 15 | Painel: marcar "pago + retirado" e dar +1 patinha | status (estados) | mudar status e pagamento | ⬜ |
| 16 | "De onde vieram": contar as origens | vetor de contagem | contar `origens` | ⬜ |
| 17 | Organizar tudo em funções | `funcao`, parâmetros, retorno | cada função vira uma rota | ⬜ |
| 18 | Juntar tudo e preparar a apresentação | revisão | 🎉 | ⬜ |

## O que é simulado

O Portugol roda numa janela de texto, então algumas coisas do site viram versões simples:

- **Localização** → a pessoa digita o **bairro** e o **CEP** (só a cidade de Vitória, ES).
- **WhatsApp** → a mensagem aparece escrita na tela.
- **QR code** → o programa pergunta de onde a pessoa veio (feira, etiqueta…).
- **Banco de dados** → vetores que guardam os dados enquanto o programa está aberto.
