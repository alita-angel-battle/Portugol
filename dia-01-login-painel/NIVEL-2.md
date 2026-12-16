# Dia 01 · Nível 2 · Login do Painel como num sistema de verdade

> O exercício básico (`LEIA-ME.md`) ensina o laço. Este aqui é o **mesmo login**, mas escrito como um card de tarefa de um time de desenvolvimento. É ele que depois vira a rota de login da API.
>
> **Como fazer:** leia os requisitos, desenhe a solução no caderno (funções, variáveis, fluxo), escreva o código à mão e só então digite no Portugol Studio.
> O gabarito está em [`gabarito/`](gabarito/). Só abra depois de tentar.

---

## 📋 O card

**Como** dona do Coelho Café,
**quero** que o painel tenha um login protegido contra quem tenta adivinhar a senha,
**para que** ninguém veja as reservas e os dados dos clientes.

### Requisitos

| # | Requisito |
|---|---|
| **R1** | O login pede **usuário** e **senha**. O único usuário é `dona`. |
| **R2** | A senha **nunca** aparece no código. O programa guarda só o **hash** dela e compara hashes (veja *O hash*, abaixo). |
| **R3** | A cada erro, a mensagem é sempre a mesma: `Usuário ou senha inválidos.` Ela nunca diz se o erro foi no usuário ou na senha. |
| **R4** | A cada **3 erros seguidos**, o sistema **bloqueia e "dorme"**, mostrando uma contagem regressiva. Depois do bloqueio, o contador de erros volta a zero. |
| **R5** | O tempo de bloqueio **dobra** a cada vez: 5 s, depois 10 s, depois 20 s… (isso se chama *backoff exponencial*). |
| **R6** | No **3º estouro** de tentativas não há mais bloqueio temporário: a conta **trava de vez** e o programa mostra `Acesso travado por segurança. Peça o desbloqueio ao suporte.` |
| **R7** | Todo evento vai para um **log de auditoria**: falha, bloqueio, sucesso e conta travada, com o tempo em ms desde o início, o usuário e o evento. No final, o programa mostra o log. |
| **R8** | Os números de configuração (3 tentativas, 3 bloqueios, 5 s, tamanho do log) são **constantes** no topo do programa, nunca "números mágicos" no meio do código. |
| **R9** | O log não pode estourar o vetor. Se encher, os próximos eventos são ignorados sem dar erro. |

### Restrições técnicas
- O código deve ser organizado em **funções**, uma responsabilidade por função.
- Só valem bibliotecas que existem no Portugol Studio (lista abaixo).

---

## 🔐 O hash

Um sistema real guarda a senha "embaralhada" por uma função de mão única, como bcrypt ou Argon2. Aqui vamos usar uma versão de estudo do **`String.hashCode()` do Java**, que usa o mesmo multiplicador 31:

```
hash = 0
para cada letra do texto:
    código = posição da letra no ALFABETO + 1     (letra fora do alfabeto → 0)
    hash = (hash * 31 + código) % 1000003
```

O alfabeto (uma constante do programa):
```
abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%&*()-_=+.,;:?/
```

O `% 1000003` mantém o número pequeno, sem estourar o `inteiro`.

### ✅ Testes do hash (como testes unitários)
A sua função `gerar_hash` **tem** que dar estes resultados:

| Entrada | Hash esperado |
|---|---|
| `123*abc` | `427201` ← esta é a senha da dona |
| `abc123` | `619131` |
| `Coelho2026!` | `270873` |

✍️ **No caderno**, calcule à mão o hash de `ab` (resposta: `33`). Isso mostra se você entendeu o algoritmo.

---

## 🧪 Critérios de aceite (casos de teste)

| Cenário | Entradas | Resultado esperado |
|---|---|---|
| Acerta de primeira | `dona` / `123*abc` | `Bem-vinda ao Painel da dona!` + log com 1 SUCESSO |
| Usuário errado, senha certa | `Dona` / `123*abc` | `Usuário ou senha inválidos.` (conta como erro) |
| Erra 3, acerta na 4ª | 3 erros e depois o login certo | bloqueio de **5 s** com contagem, e depois sucesso |
| Erra 6, acerta na 7ª | 6 erros e depois o login certo | bloqueio de 5 s, bloqueio de **10 s**, e depois sucesso |
| Erra 9 | 9 erros | 5 s, 10 s, e no 9º erro **trava de vez** (sem bloqueio de 20 s) |

💡 Para testar sem esperar muito, mude `BLOQUEIO_BASE_SEG` para `1` (é para isso que servem as constantes).

✍️ **Teste de mesa no caderno:** faça o cenário "Erra 9" com uma tabela de colunas `tentativas`, `bloqueios`, `segundos`, `travado` e `evento no log`.

---

## 🧩 Sugestão de arquitetura (assinaturas)

```
funcao inicio()                                        // o fluxo principal (o "controller")
funcao logico autenticar(cadeia usuario, cadeia senha)  // regra de negócio
funcao inteiro gerar_hash(cadeia texto)
funcao bloquear(cadeia usuario, inteiro numero_bloqueio)
funcao inteiro potencia_de_2(inteiro expoente)
funcao registrar_evento(cadeia usuario, cadeia evento)
funcao mostrar_log()
```

---

## 📚 Portugol × Java

| Portugol Studio | Java |
|---|---|
| `const inteiro MAX_TENTATIVAS = 3` | `private static final int MAX_TENTATIVAS = 3;` |
| `funcao logico autenticar(cadeia u, cadeia s)` | `static boolean autenticar(String u, String s)` |
| `retorne x` | `return x;` |
| `cadeia log_eventos[50]` (fora das funções) | `static String[] logEventos = new String[50];` |
| `e` / `ou` / `nao` | `&&` / `\|\|` / `!` |
| `inclua biblioteca Util --> u` | `import` |
| `u.aguarde(1000)` | `Thread.sleep(1000);` |
| `u.tempo_decorrido()` | `System.currentTimeMillis() - inicio` |
| `tx.numero_caracteres(s)` | `s.length()` |
| `tx.extrair_subtexto(s, i, i + 1)` | `s.substring(i, i + 1)` |
| `tx.posicao_texto(letra, ALFABETO, 0)` ⚠️ a ordem é *o que procurar*, *onde procurar* | `ALFABETO.indexOf(letra)` |
| `"FALHA " + tentativas` | `"FALHA " + tentativas` (igualzinho!) |
| `usuario == USUARIO_DONA` | `usuario.equals(USUARIO_DONA)` ⚠️ em Java, `==` em String compara a referência! |

### Funções de biblioteca que você pode usar
- **Util:** `aguarde(ms)`, `tempo_decorrido()`, `sorteia(min, max)`
- **Texto:** `numero_caracteres`, `extrair_subtexto`, `posicao_texto`, `caixa_alta`, `caixa_baixa`, `substituir`
- **Tipos:** `inteiro_para_cadeia`, `cadeia_para_inteiro`, `cadeia_e_inteiro`

O que o Portugol **não tem**: classes/objetos, exceções, threads e data/hora do relógio (por isso o log usa o tempo desde o início do programa).

---

## 🔌 Perguntas para a API (responda no caderno)

1. **R3** existe para impedir a *enumeração de usuários*. O que um atacante descobriria se a mensagem fosse "usuário não existe"?
2. No gabarito, `autenticar` calcula o hash **mesmo quando o usuário está errado**. Por quê? *(dica: pesquise "timing attack")*
3. Aqui o bloqueio "dorme" o programa inteiro. Numa API, que atende várias pessoas ao mesmo tempo, a rota não pode dormir. Onde você guardaria `tentativas`, `bloqueios` e "bloqueado até tal hora"? E o que a rota responderia durante o bloqueio? *(dica: HTTP 429)*
4. O bloqueio deveria ser por **usuário**, por **IP** ou pelos dois? O que acontece se alguém travar a conta da dona de propósito?
5. Por que um hash de verdade (bcrypt) é **lento de propósito**, e o nosso é rápido?

---

✅ **Terminei quando:** os 3 testes do hash bateram, os 5 critérios de aceite passaram no Portugol Studio e respondi às perguntas da API.
