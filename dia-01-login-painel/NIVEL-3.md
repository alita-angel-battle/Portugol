# Dia 01 · Nível 3 · O ciclo de vida da conta

> O Nível 2 tinha um único usuário, já cadastrado. Agora o sistema começa **vazio**: a pessoa cria a conta, confirma o e-mail, entra e, se esquecer a senha, recupera.
> Este é praticamente o **módulo de autenticação** da sua API, que depois vai servir para a dona e para os membros do Coelho Club.
>
> **Como fazer:** desenhe no caderno a "tabela" de usuários e os fluxos (cadastro → confirmação → login → recuperação). Depois escreva função por função.
> Gabarito: [`gabarito/contas_v3.por`](gabarito/contas_v3.por). Só abra depois de tentar.

---

## 📋 O card

**Como** cliente ou dona do Coelho Café,
**quero** criar minha conta, confirmar meu e-mail e recuperar a senha se esquecer,
**para que** só eu acesse a minha conta, mesmo sem ajuda de ninguém.

### Menu

```
1 Criar conta
2 Confirmar e-mail
3 Entrar
4 Esqueci minha senha
5 Redefinir senha com código
6 Abrir caixa de entrada     ← o "Gmail" simulado
0 Sair                        ← mostra o log de auditoria
```

Se a pessoa digitar algo que não é número no menu, o programa **não pode quebrar**: mostra `Opção inválida.`

---

## 1️⃣ Cadastro

| # | Requisito |
|---|---|
| C1 | O e-mail é guardado em **minúsculas**: `Ana@Coelho.com` e `ana@coelho.com` são a mesma conta. |
| C2 | O e-mail precisa ser válido: algo antes do `@`, um `@` só, sem espaços e um `.` no domínio (sem ser o último caractere). |
| C3 | Não pode existir duas contas com o mesmo e-mail. |
| C4 | **Política de senha:** pelo menos 8 caracteres, com minúscula, maiúscula, número e símbolo. Se faltar algo, o programa diz **o quê**. |
| C5 | A pessoa digita a senha **duas vezes**, e as duas precisam ser iguais. |
| C6 | A senha é guardada como `hash(salt + senha)`. O **salt** são 8 caracteres sorteados do alfabeto, diferentes para cada usuário. |
| C7 | A conta nasce com o **e-mail não confirmado**, e o sistema envia um código de confirmação. |

## 2️⃣ Códigos por e-mail (confirmação e recuperação)

| # | Requisito |
|---|---|
| E1 | O código tem **6 dígitos** sorteados (`100000` a `999999`). |
| E2 | O sistema guarda o **hash do código**, nunca o código. |
| E3 | O código **expira em 5 minutos**. |
| E4 | Depois de **3 códigos errados**, o código deixa de valer. |
| E5 | O código é de **uso único**: depois de usado, não vale mais. |
| E6 | Na confirmação, se o código já não vale (expirado, esgotado ou inexistente), o sistema **envia um novo** automaticamente. |
| E7 | O "envio" guarda a mensagem numa caixa de saída (vetores `email_para` e `email_texto`), que a opção 6 mostra. |
| E8 | Uma constante `MODO_DEMO`: quando `verdadeiro`, todo código é `123456`. É como o ambiente de testes de um sistema real. |

## 3️⃣ Login

| # | Requisito |
|---|---|
| L1 | Para e-mail inexistente ou senha errada, a mensagem é sempre a mesma: `E-mail ou senha inválidos.` |
| L2 | Contas com e-mail **não confirmado** não entram, mas o sistema só avisa isso **depois** de a senha estar certa. |
| L3 | Bloqueio por usuário, como no Nível 2 (3 erros → 5 s, 10 s, e no 3º estouro a conta trava). **Novidade:** o sistema **não dorme mais**. Ele guarda `bloqueado_ate` (em ms) e, enquanto o tempo não passar, responde `Muitas tentativas. Tente de novo em X s.` |
| L4 | Conta travada só destrava pela **recuperação de senha**. |

## 4️⃣ Recuperação de senha

| # | Requisito |
|---|---|
| R1 | "Esqueci minha senha" responde **sempre** `Se existir uma conta com esse e-mail, enviamos um código.`, exista a conta ou não. |
| R2 | Para redefinir, a pessoa informa e-mail + código + nova senha (duas vezes, seguindo a política). |
| R3 | Ao redefinir: gera **um salt novo**, invalida o código, marca o e-mail como confirmado (ela provou que é dona do e-mail), destrava a conta e zera os bloqueios. |
| R4 | Depois, o sistema envia um e-mail avisando: `Sua senha foi alterada. Se não foi você, fale com a gente.` |

## 5️⃣ Log de auditoria
Todo evento vai para o log: conta criada, cadastro recusado, e-mail confirmado, código errado, login ok, login recusado (e o motivo), bloqueio, conta travada, recuperação pedida, senha redefinida.

---

## 🗂️ Modelo de dados (vetores paralelos)

O Portugol não tem classes. Então cada **coluna** da tabela é um vetor, e o usuário `i` é a posição `i` de todos eles. É como uma linha de uma tabela do banco de dados:

| `i` | `emails` | `salts` | `hashes_senha` | `email_confirmado` | `tentativas` | `bloqueios` | `bloqueado_ate` | `travado` |
|---|---|---|---|---|---|---|---|---|
| 0 | ana@coelho.com | `k3$Pq9.z` | 81234 | verdadeiro | 0 | 0 | 0 | falso |

Mais os vetores dos códigos (`hash_codigo_conf`, `expira_codigo_conf`, `erros_codigo_conf` e os mesmos três para recuperação), da caixa de e-mails e do log.

✍️ **No caderno**, desenhe essa tabela e, para cada coluna, escreva o tipo que ela teria em SQL.

---

## 🧩 Sugestão de arquitetura

```
// casos de uso (em Java: os métodos do service / as rotas)
cadastrar()  confirmar_email()  entrar()  pedir_recuperacao()  redefinir_senha()

// regras de negócio
registrar_falha_login(inteiro i)
funcao inteiro validar_codigo(cadeia codigo, inteiro hash_salvo, inteiro expira, inteiro erros)
funcao cadeia validar_politica_senha(cadeia senha)        // "" = ok, senão o motivo
funcao logico email_valido(cadeia email)

// infraestrutura (em Java: repository, e-mail, utilitários)
funcao inteiro buscar_usuario(cadeia email)               // -1 = não existe
definir_senha(inteiro i, cadeia senha)                    // salt novo + hash
enviar_codigo_confirmacao(inteiro i)
enviar_email(cadeia destinatario, cadeia texto)
funcao cadeia gerar_salt()
funcao inteiro gerar_hash(cadeia texto)                   // o mesmo do Nível 2
funcao inteiro ler_numero()                               // não quebra com letras
```

`validar_codigo` devolve uma constante: `CODIGO_OK`, `CODIGO_INEXISTENTE`, `CODIGO_EXPIRADO`, `CODIGO_ESGOTADO` ou `CODIGO_INCORRETO`. É o jeito do Portugol de fazer um `enum`.

### Funções de biblioteca novas
- `tx.caixa_baixa(s)` → `s.toLowerCase()`
- `tx.posicao_texto("@", email, 0)` → `email.indexOf("@")`
- `tp.cadeia_e_inteiro(s, 10)` e `tp.cadeia_para_inteiro(s, 10)` → `Integer.parseInt` dentro de um `try/catch`
- `u.sorteia(min, max)` → `random.nextInt(...)` (num sistema real: `SecureRandom`)
- Uma função sem retorno pode sair antes com `retorne`, sem valor (como `return;`).

---

## 🧪 Critérios de aceite (com `MODO_DEMO = verdadeiro` e `BLOQUEIO_BASE_SEG = 1`)

| # | Passos | Esperado |
|---|---|---|
| 1 | Criar conta com a senha `abc` | `Senha fraca: use pelo menos 8 caracteres.` |
| 2 | Criar conta `Ana@Coelho.com` / `Coelho2026!` (duas vezes) | `Conta criada!` + um e-mail na caixa de `ana@coelho.com` |
| 3 | Entrar antes de confirmar, com a senha certa | `Confirme seu e-mail antes de entrar.` |
| 4 | Confirmar com o código `000000` | `Código incorreto.` |
| 5 | Confirmar com o código `123456` | `E-mail confirmado!` |
| 6 | Entrar | `Bem-vinda, ana@coelho.com!` |
| 7 | Criar conta de novo com `ana@coelho.com` | `Este e-mail já tem conta…` |
| 8 | Errar a senha 3 vezes e logo depois acertar | o 3º erro bloqueia, e o login certo recebe `Muitas tentativas…` |
| 9 | "Esqueci minha senha" com `ninguem@x.com` | `Se existir uma conta…` (e **nenhum** e-mail enviado) |
| 10 | "Esqueci minha senha" com `ana@coelho.com` e redefinir com `123456` / `Nova2027#` | `Senha alterada!` + e-mail de aviso |
| 11 | Redefinir de novo com o mesmo código | `Código inválido ou expirado.` (uso único) |
| 12 | Entrar com `Nova2027#` | `Bem-vinda…` (a redefinição tirou o bloqueio) |
| 13 | Digitar `x` no menu | `Opção inválida.` |

---

## 🔌 Perguntas para a API (responda no caderno)

1. O **salt** resolve qual problema? *(dica: duas pessoas com a senha `Coelho2026!`, e "rainbow tables")*
2. O cadastro diz `Este e-mail já tem conta`, mas a recuperação esconde se a conta existe. Isso é uma brecha? Como sites grandes resolvem? *(dica: responder "enviamos um e-mail" também no cadastro e mandar no e-mail "você já tem conta")*
3. Por que o código de 6 dígitos precisa de **limite de tentativas** e de **validade**? Quantos chutes um atacante levaria, em média, sem esses limites?
4. Por que guardar o **hash do código**, e não o código?
5. Por que a redefinição de senha **destrava a conta**? Isso abre alguma brecha?
6. Na API, os vetores paralelos viram quais **tabelas**? E quais colunas ganham índice único?
7. Desenhe as **rotas HTTP** (método + caminho + resposta) para cada opção do menu. Ex.: `POST /contas` → `201 Created`.

---

✅ **Terminei quando:** os 13 critérios passaram no Portugol Studio e respondi às perguntas da API.
