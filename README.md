# Estoma MVP — Plataforma para Enfermeiros Estomaterapeutas

Mini-ERP clínico para profissionais autônomos certificados em Estomaterapia no Brasil.
Áreas atendidas: ostomias, feridas e incontinência urinária.

## Stack

| Camada | Tecnologia |
|--------|-----------|
| Frontend + Backend | Next.js 14 (App Router) + TypeScript |
| Estilo | Tailwind CSS |
| Banco de dados | Supabase (PostgreSQL) |
| Autenticação | Supabase Auth |
| Armazenamento | Supabase Storage |
| Deploy | Vercel |
| Pagamentos (pós-MVP) | Stripe / Kirvano |
| IA assistiva (pós-MVP) | OpenAI API |
| NF-e (pós-MVP) | eNotas / Nuvem Fiscal |

## Estrutura do repositório

```
estoma-mvp/
├── docs/               # Documentação de produto e arquitetura
├── db/                 # Schema SQL, migrations, políticas RLS
├── prompts/            # Prompts Claude e Lovable
├── app/                # Código gerado pelo Lovable (sincronizado via GitHub)
├── tests/              # Plano de testes e cenários
├── .env.example        # Mapa de variáveis de ambiente
├── README.md
├── CHANGELOG.md
└── DECISIONS.md
```

## Setup rápido (seguir nesta ordem)

1. Criar projeto no Supabase → copiar URL e chaves para `.env`
2. Executar `db/schema.sql` no SQL Editor do Supabase
3. Executar `db/policies.sql` no SQL Editor do Supabase
4. Criar projeto no Vercel → linkar este repositório
5. Configurar variáveis de ambiente no Vercel (copiar do `.env.example`)
6. Configurar redirect URLs no Supabase Auth (ver `docs/architecture.md`)
7. Executar primeiro build no Lovable usando `prompts/lovable-build-v1.md`
8. Sincronizar Lovable → este repositório GitHub

## Conformidade

- **LGPD** — dado sensível de saúde (art. 11). RLS ativo em todas as tabelas.
- **COFEN Resolução 754/2024** — prontuário eletrônico de enfermagem
- **COFEN Resolução 736/2024** — anotações e registros de enfermagem
- **Região Supabase** — `sa-east-1` (São Paulo) obrigatório para LGPD

## Mercado-alvo

~1.200–1.600 Enfermeiros Estomaterapeutas certificados (SOBEST) no Brasil.
Parceiro estratégico: SOBEST (distribuição e validação).
