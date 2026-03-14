# Arquitetura Técnica — Estoma MVP

## Stack

| Camada | Tecnologia | Versão | Motivo |
|--------|-----------|--------|--------|
| Framework | Next.js App Router | 14.x | SSR nativo, file-based routing, suporte oficial Supabase |
| Linguagem | TypeScript | 5.x | Tipagem forte, reduz bugs no código gerado por IA |
| Estilo | Tailwind CSS | 3.x | Gerado bem pelo Lovable, responsivo por padrão |
| Backend / DB | Supabase (PostgreSQL) | latest | Open-source, RLS nativo, storage, auth integrado |
| Auth | Supabase Auth | — | Email/password, sessão gerenciada, redirect URLs |
| Storage | Supabase Storage | — | Bucket privado para fotos clínicas |
| Deploy | Vercel | — | CI/CD automático via GitHub, preview deployments |
| Gerador | Lovable | — | Geração inicial do scaffold full-stack |

## Decisão de região

Supabase: **sa-east-1 (São Paulo)** — obrigatório para LGPD com dado de saúde.

## Estrutura de pastas (Next.js App Router)

```
app/
├── (auth)/
│   ├── login/page.tsx
│   ├── register/page.tsx
│   ├── forgot-password/page.tsx
│   └── update-password/page.tsx
├── (app)/
│   ├── layout.tsx              ← sidebar + auth guard
│   ├── onboarding/page.tsx
│   └── dashboard/
│       ├── page.tsx            ← home
│       ├── agenda/
│       ├── pacientes/
│       ├── financeiro/
│       └── configuracoes/
├── layout.tsx
└── globals.css

lib/
├── supabase/
│   ├── client.ts               ← createBrowserClient (use client)
│   └── server.ts               ← createServerClient (Server Components)
├── utils.ts
└── constants.ts

types/
└── database.ts                 ← tipos gerados do schema Supabase

components/
├── ui/                         ← componentes base (Button, Input, etc.)
├── layout/                     ← Sidebar, Header, BottomNav
├── patients/                   ← PatientCard, PatientForm
├── appointments/               ← AppointmentCard, CalendarView
├── wounds/                     ← WoundAssessmentForm, PhotoTimeline
├── ostomies/                   ← OstomyAssessmentForm
└── charts/                     ← componentes financeiros
```

## Camadas de acesso ao Supabase

```
Client Components  →  lib/supabase/client.ts  (createBrowserClient)
Server Components  →  lib/supabase/server.ts  (createServerClient com cookies)
Server Actions     →  lib/supabase/server.ts
```

**Nunca usar o client do browser em Server Components** — isso causa vazamento de sessão.

## Segurança

- RLS ativo em todas as tabelas (ver `db/policies.sql`)
- Função `effective_owner_id()` resolve o owner correto para perfis restritos
- Storage bucket `clinical-photos` é private — acesso via signed URLs (1h de expiração)
- SUPABASE_SERVICE_ROLE_KEY nunca exposta no client (apenas server-side)
- Variáveis `NEXT_PUBLIC_*` são seguras para expor (anon key tem RLS como proteção)

## Fluxo de autenticação

```
/register → Supabase Auth cria usuário → trigger cria profile
         → email de confirmação enviado
         → usuário confirma email
         → login → verifica profile.role
         → se role = admin → /dashboard
         → se role = restricted → /dashboard (visão limitada)
         → se perfil incompleto → /onboarding
```

## Redirect URLs do Supabase Auth (configurar no painel)

```
Site URL:         https://seudominio.com.br
Redirect URLs:    http://localhost:3000/**
                  https://*.vercel.app/**
                  https://seudominio.com.br/**
```

## Variáveis de ambiente

| Variável | Onde | Quem usa |
|----------|------|---------|
| NEXT_PUBLIC_SUPABASE_URL | client + server | Supabase client init |
| NEXT_PUBLIC_SUPABASE_ANON_KEY | client + server | Supabase anon access |
| SUPABASE_SERVICE_ROLE_KEY | server only | Operações admin (nunca no browser) |
| NEXT_PUBLIC_APP_URL | client | Links de redirecionamento |
| NEXT_PUBLIC_SITE_URL | client | Supabase auth redirect |

## Integrações futuras (pós-MVP)

| Integração | Quando | Pacote |
|-----------|--------|--------|
| Pagamentos | MVP 2 | stripe / kirvano SDK |
| IA assistiva | MVP 2 | openai SDK |
| NFS-e | MVP 2 | eNotas / Nuvem Fiscal REST API |
| Email transacional | MVP 2 | resend |

## Limites de escala do plano atual

| Recurso | Supabase Free | Supabase Pro |
|---------|--------------|-------------|
| Banco | 500MB | 8GB+ |
| Storage | 1GB | 100GB+ |
| Usuários | ilimitado | ilimitado |
| Edge Functions | 500k invocações/mês | 2M+ |

Para até ~200 usuários ativos, o plano Free do Supabase é suficiente.
Migrar para Pro antes de lançamento público (inclui DPA formal para LGPD).
