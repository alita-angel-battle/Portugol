# Dia 17 · Login, Nível 3: o ciclo de vida da conta

> No [Dia 11](../dia-11-login-nivel-2/) o sistema tinha um único usuário, já cadastrado. Agora ele começa **vazio**: a pessoa cria a conta, confirma o e-mail, entra e, se esquecer a senha, recupera.
> Este é praticamente o **módulo de autenticação** da sua API, que depois vai servir para a dona e para os membros do Coelho Club.
>
> O nível é dividido em **4 partes**, e cada parte acrescenta funções à anterior. Faça uma parte por vez (se pesar, uma por dia):
>
> | Parte | O que entra | Gabarito |
> |---|---|---|
> | **3A** | Cadastro | [`contas_3a_cadastro.por`](gabarito/contas_3a_cadastro.por) |
> | **3B** | Confirmação por e-mail | [`contas_3b_confirmacao.por`](gabarito/contas_3b_confirmacao.por) |
> | **3C** | Login com bloqueio | [`contas_3c_login.por`](gabarito/contas_3c_login.por) |
> | **3D** | Recuperação de senha | [`contas_3d_recuperacao.por`](gabarito/contas_3d_recuperacao.por) |
>
> Só abra cada gabarito depois de tentar no caderno.

---

## 🗂️ Antes de começar: o modelo de dados (vetores paralelos)

O Portugol não tem classes. Então cada **coluna** da tabela é um vetor, e o usuário `i` é a posição `i` de todos eles. É como uma linha de uma tabela do banco de dados:

| `i` | `emails` | `salts` | `hashesSenha` | `emailConfirmado` | `tentativas` | `bloqueios` | `bloqueadoAte` | `travado` |
|---|---|---|---|---|---|---|---|---|
| 0 | ana@coelho.com | `k3$Pq9.z` | 81234 | verdadeiro | 0 | 0 | 0 | falso |

As colunas entram aos poucos: a 3A usa só as 3 primeiras, a 3B acrescenta `emailConfirmado` e a 3C, as de bloqueio. Os códigos por e-mail têm vetores próprios (`hashCodigoConf`, `expiraCodigoConf`, `errosCodigoConf`, e os mesmos três para recuperação na 3D), assim como a caixa de e-mails e o log.

✍️ **No caderno**, desenhe essa tabela e, para cada coluna, escreva o tipo que ela teria em SQL.

💡 **Aquecimento:** se você ainda não fez nenhum exercício de vetores paralelos, faça um pequeno antes (por exemplo: nomes e notas de 5 alunos, mostrando o nome de quem tirou a maior nota).

### O menu completo (vai sendo montado parte por parte)
```
1 Criar conta                    (3A)
2 Confirmar e-mail               (3B)
3 Entrar                         (3C)
4 Esqueci minha senha            (3D)
5 Redefinir senha com código     (3D)
6 Abrir caixa de entrada         (3B) ← o "Gmail" simulado
0 Sair                           (3A) ← mostra o log de auditoria
```

Requisitos que valem em **todas** as partes:
- Se a pessoa digitar algo que não é número no menu, o programa **não pode quebrar**: mostra `Opção inválida.`
- Todo evento vai para o **log de auditoria**.
- Funções e procedimentos com comentário `// Função responsável por…`, nomes em camelCase, constantes em MAIÚSCULAS e parênteses em cada parte das condições compostas.

---

## 3A · Cadastro

### Análise IPO
| Entradas | Processamento | Saídas |
|---|---|---|
| e-mail, senha e confirmação da senha | normalizar o e-mail; validar formato, duplicidade e política de senha; sortear o salt; calcular o hash; guardar nos vetores | `Conta criada…` ou o motivo da recusa |

### Requisitos
| # | Requisito |
|---|---|
| C1 | O e-mail é guardado em **minúsculas**: `Ana@Coelho.com` e `ana@coelho.com` são a mesma conta. |
| C2 | O e-mail precisa ser válido: algo antes do `@`, um `@` só, sem espaços, um `.` no domínio depois de pelo menos uma letra, e **não pode terminar em ponto**. |
| C3 | Não pode existir duas contas com o mesmo e-mail. |
| C4 | **Política de senha:** pelo menos 8 caracteres, com minúscula, maiúscula, número e símbolo. Se faltar algo, o programa diz **o quê**. |
| C5 | A pessoa digita a senha **duas vezes**, e as duas precisam ser iguais. |
| C6 | A senha é guardada como `gerarHash(salt + senha)`. O **salt** são 8 caracteres sorteados do alfabeto, diferentes para cada usuário. |

### Funções e procedimentos da 3A
```
// funções
funcao cadeia validarPoliticaSenha(cadeia senha)        // "" = ok, senão o motivo
funcao logico emailValido(cadeia email)
funcao inteiro buscarUsuario(cadeia email)               // -1 = não existe
funcao cadeia gerarSalt()
funcao inteiro gerarHash(cadeia texto)                   // o mesmo do Nível 2
funcao logico contemAlgum(cadeia texto, cadeia conjunto)
funcao inteiro lerNumero()                               // não quebra com letras
// procedimentos
funcao inicio()
funcao cadastrar()
funcao definirSenha(inteiro i, cadeia senha)             // salt novo + hash
funcao registrarEvento(cadeia usuario, cadeia evento)
funcao mostrarLog()
```

### Testes
| Teste | Entrada | Resultado esperado |
|---|---|---|
| A01 | `ana@x.com.` | `E-mail inválido.` |
| A02 | `ana@@x.com`, `semarroba.com`, `a b@x.com`, `@x.com`, `ana@.com` | `E-mail inválido.` em todos |
| A03 | `ana@x.com` / `abc` | `Senha fraca: use pelo menos 8 caracteres.` |
| A04 | senha `Coelho2026` | `Senha fraca: falta um símbolo…` |
| A05 | senhas `coelho2026!`, `COELHO2026!`, `Coelhoooo!` | falta maiúscula, falta minúscula, falta número |
| A06 | `Coelho2026!` e confirmação `Coelho2026?` | `As senhas não são iguais.` |
| A07 | `Ana@X.com` / `Coelho2026!` duas vezes | `Conta criada para ana@x.com!` |
| A08 | criar de novo com `ana@x.com` | `Este e-mail já tem conta.` |
| A09 | `x` no menu | `Opção inválida.` |

**Dados de limite:** senha com exatamente 7 e exatamente 8 caracteres; e-mail com um único caractere antes do `@` (`a@x.com`, que é válido).

---

## 3B · Confirmação por e-mail

### Análise IPO
| Entradas | Processamento | Saídas |
|---|---|---|
| e-mail e código | sortear o código, guardar o hash e a validade, "enviar" o e-mail; validar o código recebido | `E-mail confirmado!`, `Código incorreto.` ou `Enviamos um novo` |

### Requisitos
| # | Requisito |
|---|---|
| C7 | A conta nasce com o **e-mail não confirmado**, e o cadastro já envia um código. |
| E1 | O código tem **6 dígitos** sorteados (`100000` a `999999`). |
| E2 | O sistema guarda o **hash do código**, nunca o código. |
| E3 | O código **expira em 5 minutos**. O texto do e-mail calcula os minutos a partir da constante `VALIDADE_CODIGO_MS`, sem escrever "5" no meio da mensagem. |
| E4 | Depois de **3 códigos errados**, o código deixa de valer. |
| E5 | O código é de **uso único**: depois de usado, não vale mais. |
| E6 | Se o código já não vale (expirado, esgotado ou inexistente), o sistema **envia um novo** automaticamente. |
| E7 | O "envio" guarda a mensagem numa caixa de saída (vetores `emailPara` e `emailTexto`), que a opção 6 mostra. |
| E8 | Uma constante `MODO_DEMO`: quando `verdadeiro`, todo código é `123456`. É como o ambiente de testes de um sistema real. |

### Novas funções e procedimentos
```
// funções
funcao inteiro validarCodigo(cadeia codigo, inteiro hashSalvo, inteiro expira, inteiro erros)
funcao inteiro novoCodigo()
funcao inteiro minutosValidade()
// procedimentos
funcao confirmarEmail()
funcao enviarCodigoConfirmacao(inteiro i)
funcao enviarEmail(cadeia destinatario, cadeia texto)
funcao abrirCaixaDeEntrada()
```

`validarCodigo` devolve uma constante: `CODIGO_OK`, `CODIGO_INEXISTENTE`, `CODIGO_EXPIRADO`, `CODIGO_ESGOTADO` ou `CODIGO_INCORRETO`. É o jeito do Portugol de fazer um `enum`.

### Testes (com `MODO_DEMO = verdadeiro`)
| Teste | Entrada | Resultado esperado |
|---|---|---|
| B01 | criar `ana@x.com` e abrir a caixa (opção 6) | 1 e-mail com o código e `Vale 5 minutos.` |
| B02 | confirmar com `111111`, `222222`, `333333` | `Código incorreto.` três vezes |
| B03 | confirmar com `123456` (o certo, mas depois de 3 erros) | `Esse código não vale mais. Enviamos um novo.` e 2 e-mails na caixa |
| B04 | confirmar com `123456` | `E-mail confirmado!` |
| B05 | confirmar de novo | `Este e-mail já está confirmado.` |
| B06 | confirmar `ninguem@x.com` | `Código inválido.` |

---

## 3C · Login com bloqueio

### Análise IPO
| Entradas | Processamento | Saídas |
|---|---|---|
| e-mail e senha | buscar o usuário; conferir travado e `bloqueadoAte`; comparar `gerarHash(salt + senha)`; contar erros | boas-vindas, erro genérico, `Tente de novo em X s.` ou conta travada |

### Requisitos
| # | Requisito |
|---|---|
| L1 | Para e-mail inexistente ou senha errada, a mensagem é sempre a mesma: `E-mail ou senha inválidos.` |
| L2 | Contas com e-mail **não confirmado** não entram, mas o sistema só avisa isso **depois** de a senha estar certa. |
| L3 | Bloqueio por usuário, como no Nível 2 (3 erros → 5 s, 10 s, e no 3º estouro a conta trava). **Novidade:** o sistema **não dorme mais**. Ele guarda `bloqueadoAte` (em ms) e, enquanto o tempo não passar, responde `Muitas tentativas. Tente de novo em X s.` |
| L4 | Conta travada mostra `Conta travada por segurança.` (na 3D ela ganha um jeito de destravar). |

### Novas funções e procedimentos
```
// funções
funcao inteiro potenciaDe2(inteiro expoente)
// procedimentos
funcao entrar()
funcao registrarFalhaLogin(inteiro i)
```

### Testes (com `MODO_DEMO = verdadeiro` e `BLOQUEIO_BASE_SEG = 60`)
Como este nível não dorme, 60 s não atrasa os testes, e dá tempo de digitar e-mail e senha antes de o bloqueio acabar.

| Teste | Entrada | Resultado esperado |
|---|---|---|
| C01 | entrar antes de confirmar, com a senha certa | `Confirme seu e-mail antes de entrar.` |
| C02 | confirmar e entrar | `Bem-vinda, ana@x.com!` |
| C03 | errar a senha 3 vezes | `E-mail ou senha inválidos.` três vezes |
| C04 | logo depois, a senha certa | `Muitas tentativas. Tente de novo em 60 s.` |
| C05 | entrar com `ninguem@x.com` | `E-mail ou senha inválidos.` |
| C06 | com `BLOQUEIO_BASE_SEG = 0`, errar 9 vezes e acertar | `Conta travada por segurança…` |

---

## 3D · Recuperação de senha

### Análise IPO
| Entradas | Processamento | Saídas |
|---|---|---|
| e-mail; depois e-mail, código e nova senha (duas vezes) | gerar e enviar o código de recuperação; validar o código; aplicar a política; trocar salt e hash; destravar | mensagem genérica no pedido; `Senha alterada!` ou o motivo da recusa; e-mail de aviso |

### Requisitos
| # | Requisito |
|---|---|
| R1 | "Esqueci minha senha" responde **sempre** `Se existir uma conta com esse e-mail, enviamos um código.`, exista a conta ou não. |
| R2 | Para redefinir, a pessoa informa e-mail + código + nova senha (duas vezes, seguindo a política). |
| R3 | Ao redefinir: gera **um salt novo**, invalida o código, marca o e-mail como confirmado (ela provou que é dona do e-mail), destrava a conta e zera os bloqueios. |
| R4 | Depois, o sistema envia um e-mail avisando: `Sua senha foi alterada. Se não foi você, fale com a gente.` |
| R5 | A mensagem de conta travada passa a orientar: `Use 'Esqueci minha senha' para desbloquear.` |

### Novos procedimentos
```
funcao pedirRecuperacao()
funcao redefinirSenha()
```

### Testes (com `MODO_DEMO = verdadeiro` e `BLOQUEIO_BASE_SEG = 60`)
| Teste | Passos | Resultado esperado |
|---|---|---|
| D01 | criar conta com a senha `abc` | `Senha fraca: use pelo menos 8 caracteres.` |
| D02 | criar conta `Ana@Coelho.com` / `Coelho2026!` (duas vezes) | `Conta criada!` + um e-mail na caixa de `ana@coelho.com` |
| D03 | entrar antes de confirmar, com a senha certa | `Confirme seu e-mail antes de entrar.` |
| D04 | confirmar com o código `000000` | `Código incorreto.` |
| D05 | confirmar com o código `123456` | `E-mail confirmado!` |
| D06 | entrar | `Bem-vinda, ana@coelho.com!` |
| D07 | criar conta de novo com `ana@coelho.com` | `Este e-mail já tem conta…` |
| D08 | errar a senha 3 vezes e logo depois acertar | o 3º erro bloqueia, e o login certo recebe `Muitas tentativas…` |
| D09 | "Esqueci minha senha" com `ninguem@x.com` | `Se existir uma conta…` (e **nenhum** e-mail enviado) |
| D10 | "Esqueci minha senha" com `ana@coelho.com` e redefinir com `123456` / `Nova2027#` | `Senha alterada!` + e-mail de aviso |
| D11 | redefinir de novo com o mesmo código | `Código inválido ou expirado.` (uso único) |
| D12 | entrar com `Nova2027#` | `Bem-vinda…` (a redefinição tirou o bloqueio) |
| D13 | digitar `x` no menu | `Opção inválida.` |

---

## 🔌 Perguntas para a API (responda no caderno)

1. O **salt** resolve qual problema? *(dica: duas pessoas com a senha `Coelho2026!`, e "rainbow tables")*
2. O cadastro diz `Este e-mail já tem conta`, mas a recuperação esconde se a conta existe. Isso é uma brecha? Como sites grandes resolvem? *(dica: responder "enviamos um e-mail" também no cadastro e mandar no e-mail "você já tem conta")*
3. Não é só o cadastro: `Conta travada`, `Muitas tentativas` e `Este e-mail já está confirmado` só aparecem para contas que existem. Elas também revelam quem tem conta? Vale esconder, mesmo deixando a mensagem menos útil para a pessoa de verdade? Decida e justifique.
4. Por que o código de 6 dígitos precisa de **limite de tentativas** e de **validade**? Quantos chutes um atacante levaria, em média, sem esses limites?
5. Por que guardar o **hash do código**, e não o código?
6. Por que a redefinição de senha **destrava a conta**? Isso abre alguma brecha?
7. Na API, os vetores paralelos viram quais **tabelas**? E quais colunas ganham índice único?
8. Desenhe as **rotas HTTP** (método + caminho + resposta) para cada opção do menu. Ex.: `POST /contas` → `201 Created`.

---

✅ **Terminei quando:** cada parte passou nos seus testes no Portugol Studio e respondi às perguntas da API.
