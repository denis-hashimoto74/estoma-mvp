# DECISIONS.md — Registro de Decisões do Estoma MVP

Cada decisão aqui foi tomada de forma deliberada. Se você quiser mudar algo, leia o contexto e a consequência antes.

---

## DEC-001 — Stack principal: Claude + Lovable + GitHub + Vercel + Supabase

**Data:** início do projeto
**Status:** ✅ Confirmada

**Contexto:** Avaliamos Lovable Cloud como alternativa ao Supabase standalone.

**Decisão:** Supabase standalone, região `sa-east-1` (São Paulo).

**Motivo:**
- Dados de saúde são categoria especial na LGPD (art. 11)
- Lovable Cloud não oferece DPA (Data Processing Agreement) formal
- Com Supabase standalone, controlamos exatamente onde os dados estão
- Migração futura para self-hosted Supabase é possível sem perda de dados

**Consequência se reverter:** Risco legal com LGPD. Não reverter.

---

## DEC-002 — Região Supabase: sa-east-1 (São Paulo)

**Data:** início do projeto
**Status:** ✅ Confirmada

**Motivo:** Dados de pacientes (prontuário eletrônico) processados em território nacional reduz risco LGPD e é exigência razoável de auditoria futura pela COFEN.

---

## DEC-003 — NFS-e fora do MVP 1

**Data:** início do projeto
**Status:** ✅ Confirmada

**Motivo:** Integração com eNotas/Nuvem Fiscal é complexa, varia por município e não valida o produto. Faturamento manual no MVP 1 é aceitável para <50 usuários iniciais.

**Revisão:** Incluir no MVP 2 quando atingir 50 assinantes ativos.

---

## DEC-004 — OpenAI API fora do MVP 1

**Data:** início do projeto
**Status:** ✅ Confirmada

**Motivo:** A IA assistiva para documentação clínica é diferencial competitivo, mas não é o núcleo do MVP. O risco é complexidade de integração e custo variável antes de validar o produto.

**Revisão:** Incluir no MVP 2.

---

## DEC-005 — Pagamentos fora do MVP 1

**Data:** início do projeto
**Status:** ✅ Confirmada

**Motivo:** Validar o produto com usuários beta gratuitos ou com cobrança manual antes de integrar Stripe/Kirvano.

**Revisão:** Incluir assim que atingir primeiros 10 usuários dispostos a pagar.

---

## DEC-006 — Next.js App Router com Supabase

**Data:** início do projeto
**Status:** ⚠️ Atenção na execução

**Motivo:** Lovable gera Next.js App Router por padrão. Supabase + App Router requer inicialização separada do cliente em Server Components vs Client Components.

**Ação necessária:** O prompt do Lovable especifica `@supabase/ssr` e boundaries `use client` explícitos. Revisar código gerado antes de qualquer deploy.

---

## DEC-007 — Idioma da plataforma: Português Brasileiro

**Data:** início do projeto
**Status:** ✅ Confirmada

**Motivo:** Público 100% brasileiro, terminologia clínica em PT-BR, conformidade com COFEN exige documentação em português.

---

## DEC-008 — Modelo de dados: extensível desde o início

**Data:** início do projeto
**Status:** ✅ Confirmada

**Motivo:** As três áreas clínicas (ostomia, ferida, incontinência) têm entidades próprias mas compartilham paciente, consulta e evolução. O schema foi desenhado para suportar as três áreas desde o MVP 1, mesmo que a UI exponha apenas uma ou duas inicialmente.
