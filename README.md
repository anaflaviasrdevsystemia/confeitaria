# Confeitaria da Edvânia

App de gestão das entregas de bolos: **Nova entrega**, **Clientes** e **Painel financeiro**.
Site estático (HTML + JS), sem build. Feito para o celular, funciona também no computador.

Com a configuração completa abaixo:
- entra com **conta Google**, e só os e-mails autorizados veem e salvam;
- **tudo fica salvo na nuvem** (Supabase), e o celular de cada pessoa mostra os mesmos dados;
- se a internet cair, o app guarda no aparelho e envia quando ela voltar.

```
GitHub (arquivos)  →  Vercel (link do app)
                          │
                    Supabase (banco + login)  ←  Google (botão "Entrar com Google")
```

---

## Passo 1 — Supabase ✅ (já feito)

O projeto **confeitaria-da-edvania** já está criado (região São Paulo), com as tabelas, a segurança,
os 3 clientes cadastrados e o `config.js` preenchido.
E-mails autorizados hoje: `sreis0428@gmail.com`. Para incluir outro, veja "Dia a dia" abaixo.

## Passo 2 — Publicar na Vercel

1. Crie um repositório no GitHub e envie estes arquivos (*Add file → Upload files*).
2. Em https://vercel.com: **Add New… → Project → Import** o repositório → **Deploy** (Framework: *Other*).
3. Anote o link gerado, ex.: `https://confeitaria-da-edvania.vercel.app`.

## Passo 3 — Login com Google

**3a. No Google Cloud** (https://console.cloud.google.com, com a sua conta Google)
1. Crie um projeto (ex.: "Confeitaria da Edvânia").
2. **APIs e serviços → Tela de consentimento OAuth**: tipo **Externo**, nome do app, seu e-mail. Salve.
   Em **Público-alvo / Usuários de teste**, adicione o seu e-mail e o da sua mãe
   (ou clique em **Publicar app** — para login simples não precisa de verificação).
3. **Credenciais → Criar credenciais → ID do cliente OAuth → Aplicativo da Web**.
   Em **URIs de redirecionamento autorizados**, cole:
   `https://tiwcuqdhaexaouvmemes.supabase.co/auth/v1/callback`
4. Copie o **ID do cliente** e a **Chave secreta do cliente**.

**3b. No Supabase**
1. **Authentication → Sign In / Providers → Google**: ative, cole o ID e a chave secreta. Salve.
2. **Authentication → URL Configuration**: em **Site URL** coloque o link da Vercel,
   e adicione o mesmo link em **Redirect URLs**.

Pronto. Abra o link da Vercel, toque em **Entrar com Google** e escolha a conta.
O celular lembra o login — sua mãe só faz isso uma vez.

---

## Dia a dia

- **Incluir outra pessoa:** no Supabase, SQL Editor:
  `insert into public.acesso (email) values ('novo.email@gmail.com');`
- **Status no topo do app:** bolinha verde = *Sincronizado*; laranja = sem internet (salvo no aparelho, envia depois).
- **Cópia extra de segurança:** no Painel, **Copiar backup** gera um texto com tudo. Cole numa conversa
  sua no WhatsApp de vez em quando. **Restaurar backup** traz os dados de volta.
- O plano grátis do Supabase pausa projetos parados por 7 dias sem uso (os dados não se perdem;
  é só entrar no painel do Supabase e clicar em *Restore*). Com uso diário isso não acontece.

## No celular da sua mãe

Abra o link → **Adicionar à tela inicial** (Chrome: menu ⋮ · iPhone/Safari: botão Compartilhar).
Fica com ícone, igual a um aplicativo.

## Arquivos

| Arquivo | Para que serve |
|---|---|
| `index.html` | O app inteiro |
| `config.js` | Endereço e chave do Supabase, e se exige login |
| `supabase.sql` | Cria as tabelas, a lista de e-mails autorizados e a segurança |
| `vercel.json` | Evita que o celular guarde versão velha do app |
