# GUIA DE SETUP — Estoma MVP
# Para seguir do zero, sem conhecimento técnico
# Tempo estimado: 2–3 horas na primeira vez

---

## O QUE VOCÊ VAI CRIAR HOJE

Ao final deste guia você terá:
- Um repositório GitHub com toda a documentação
- Um banco de dados no Supabase com as tabelas prontas
- Um deploy automático no Vercel
- O app gerado pelo Lovable conectado a tudo isso

---

## PASSO 1 — Criar conta no GitHub (se ainda não tem)

1. Acesse https://github.com
2. Clique em "Sign up"
3. Use um email profissional
4. Escolha o plano gratuito

**Depois de criar a conta:**
1. Clique em "+" no canto superior direito
2. Clique em "New repository"
3. Nome do repositório: `estoma-mvp`
4. Deixe como "Private"
5. Marque "Add a README file"
6. Clique em "Create repository"

✅ Pronto. Você tem o repositório.

---

## PASSO 2 — Criar conta no Supabase

1. Acesse https://supabase.com
2. Clique em "Start your project"
3. Faça login com sua conta GitHub (mais fácil)
4. Clique em "New project"
5. Preencha:
   - **Organization:** seu nome ou nome do projeto
   - **Project name:** `estoma-mvp`
   - **Database password:** crie uma senha forte e SALVE em lugar seguro
   - **Region:** `South America (São Paulo)` ← OBRIGATÓRIO para LGPD
6. Clique em "Create new project"
7. Aguarde ~2 minutos até aparecer "Project is ready"

### 2a — Copiar as chaves do Supabase

1. No painel do projeto, clique em "Project Settings" (ícone de engrenagem, menu lateral)
2. Clique em "API"
3. Você verá:
   - **Project URL** → copie e salve (começa com `https://`)
   - **anon public** → copie e salve (começa com `eyJ`)
   - **service_role** → copie e salve (começa com `eyJ`) ⚠️ nunca divulgue esta chave

### 2b — Executar o schema do banco

1. No menu lateral do Supabase, clique em "SQL Editor"
2. Clique em "New query"
3. Abra o arquivo `db/schema.sql` deste repositório
4. Selecione todo o conteúdo (Ctrl+A) e cole no editor
5. Clique em "Run" (botão verde)
6. Deve aparecer "Success. No rows returned"

**Repita para o arquivo de políticas:**
1. Clique em "New query" novamente
2. Abra o arquivo `db/policies.sql`
3. Cole e clique em "Run"

### 2c — Configurar URLs de autenticação

1. No menu lateral, clique em "Authentication"
2. Clique em "URL Configuration"
3. Em **Site URL**, coloque: `http://localhost:3000`
   (vai mudar para seu domínio real depois)
4. Em **Redirect URLs**, clique em "Add URL" e adicione estas três:
   - `http://localhost:3000/**`
   - `https://*.vercel.app/**`
   - (seu domínio futuro quando tiver: `https://seudominio.com.br/**`)
5. Clique em "Save"

### 2d — Criar bucket de fotos

1. No menu lateral, clique em "Storage"
2. Clique em "New bucket"
3. Preencha:
   - **Name:** `clinical-photos`
   - **Public bucket:** deixe DESLIGADO (fotos são privadas)
4. Clique em "Save"

✅ Supabase configurado.

---

## PASSO 3 — Criar conta no Vercel

1. Acesse https://vercel.com
2. Clique em "Sign Up"
3. Escolha "Continue with GitHub"
4. Autorize o acesso

**Ainda não vamos fazer o deploy agora** — o Vercel vai se conectar automaticamente depois que o Lovable gerar o código.

✅ Conta criada. Aguarde o Passo 5.

---

## PASSO 4 — Criar conta no Lovable

1. Acesse https://lovable.dev
2. Clique em "Get started"
3. Faça login com GitHub
4. Instale o app do Lovable no seu GitHub quando solicitado
   (vai pedir permissão para acessar seus repositórios)

✅ Lovable conectado ao GitHub.

---

## PASSO 5 — Primeiro build no Lovable

1. No Lovable, clique em "New project"
2. Nome: `estoma-mvp`
3. Cole o conteúdo COMPLETO do arquivo `prompts/lovable-build-v1.md` na caixa de prompt
4. Clique em "Generate"
5. Aguarde (pode levar 5–10 minutos)

**Quando terminar:**
1. Clique em "Sync to GitHub"
2. Selecione o repositório `estoma-mvp` que você criou no Passo 1
3. Confirme o sync

✅ Código gerado e no GitHub.

---

## PASSO 6 — Conectar Vercel ao GitHub

1. Acesse https://vercel.com/new
2. Clique em "Import Git Repository"
3. Selecione `estoma-mvp`
4. Clique em "Import"
5. Na tela de configuração, **antes de clicar Deploy**, adicione as variáveis de ambiente:
   - Clique em "Environment Variables"
   - Adicione cada uma das variáveis abaixo (copie os valores do Passo 2a):

| Variável | Valor |
|----------|-------|
| `NEXT_PUBLIC_SUPABASE_URL` | sua Project URL do Supabase |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | sua anon key do Supabase |
| `NEXT_PUBLIC_APP_URL` | `https://estoma-mvp.vercel.app` (vai aparecer depois do deploy) |
| `NEXT_PUBLIC_SITE_URL` | `https://estoma-mvp.vercel.app` |

6. Clique em "Deploy"
7. Aguarde ~3 minutos

**Quando terminar, você terá uma URL do tipo:**
`https://estoma-mvp-abc123.vercel.app`

Guarde essa URL.

### 6a — Atualizar URLs no Supabase com a URL real do Vercel

Volte ao Supabase:
1. Authentication → URL Configuration
2. Atualize o **Site URL** para a URL do Vercel
3. Adicione a URL específica em Redirect URLs também
4. Salve

✅ App no ar.

---

## PASSO 7 — Testar se tudo funciona

Abra a URL do Vercel e teste:

- [ ] Página de login carrega sem erro
- [ ] Consigo me registrar com email e senha
- [ ] Recebo email de confirmação (se configurado) ou entro direto
- [ ] Vejo o dashboard após login
- [ ] Consigo adicionar um paciente de teste
- [ ] Consigo criar um agendamento

Se algo quebrar → veja a seção "Problemas comuns" abaixo.

---

## PROBLEMAS COMUNS

**"Invalid redirect URL" ao fazer login:**
→ Volte ao Supabase → Authentication → URL Configuration
→ Verifique se a URL do Vercel está na lista de Redirect URLs

**App abre mas dá erro de banco:**
→ Verifique as variáveis de ambiente no Vercel
→ Certifique que NEXT_PUBLIC_SUPABASE_URL não tem barra no final

**Página em branco:**
→ Verifique os logs: Vercel Dashboard → seu projeto → Deployments → clique no deploy → View logs

---

## AUTOMAÇÃO COM COWORK (em desenvolvimento)

O Cowork pode ajudar a manter os arquivos organizados na pasta local do projeto.
Configuração específica via Cowork será documentada em versão futura deste guia.

Por enquanto, os passos acima são manuais mas cada um tem no máximo 3–5 cliques — e você só faz uma vez.

---

## PRÓXIMOS PASSOS APÓS SETUP

1. Teste o app com um cenário real (cadastrar paciente fictício, criar consulta, registrar ferida)
2. Abra o código no Lovable e faça ajustes se necessário
3. Me envie os pontos que não funcionaram para eu gerar o prompt de correção
4. Quando o fluxo principal funcionar: defina o preço e abra para os primeiros usuários beta
