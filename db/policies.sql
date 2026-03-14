-- ============================================================
-- ESTOMA MVP — Políticas de Segurança (RLS)
-- Row Level Security — LGPD conformidade
-- Executar DEPOIS do schema.sql
-- ============================================================

-- Habilitar RLS em todas as tabelas com dados clínicos
alter table public.profiles enable row level security;
alter table public.patients enable row level security;
alter table public.appointments enable row level security;
alter table public.nursing_records enable row level security;
alter table public.wounds enable row level security;
alter table public.wound_assessments enable row level security;
alter table public.ostomies enable row level security;
alter table public.ostomy_assessments enable row level security;
alter table public.ui_assessments enable row level security;
alter table public.voiding_diary enable row level security;
alter table public.clinical_photos enable row level security;

-- ============================================================
-- PROFILES
-- ============================================================

-- Cada usuário vê apenas seu próprio perfil
create policy "profiles: ver proprio perfil"
  on public.profiles for select
  using (auth.uid() = id);

-- Admin pode ver perfis restritos que criou
create policy "profiles: admin ve perfis restritos"
  on public.profiles for select
  using (
    auth.uid() = owner_id
  );

create policy "profiles: atualizar proprio perfil"
  on public.profiles for update
  using (auth.uid() = id);

-- ============================================================
-- FUNÇÃO AUXILIAR: retorna o owner_id efetivo
-- (para perfis restritos, retorna o admin deles)
-- ============================================================

create or replace function public.effective_owner_id()
returns uuid as $$
declare
  v_role text;
  v_owner_id uuid;
begin
  select role, owner_id into v_role, v_owner_id
  from public.profiles
  where id = auth.uid();

  if v_role = 'restricted' then
    return v_owner_id;
  else
    return auth.uid();
  end if;
end;
$$ language plpgsql security definer stable;

-- ============================================================
-- PATIENTS
-- ============================================================

create policy "patients: ver pacientes do owner"
  on public.patients for select
  using (owner_id = public.effective_owner_id());

create policy "patients: inserir pacientes"
  on public.patients for insert
  with check (owner_id = public.effective_owner_id());

create policy "patients: atualizar pacientes do owner"
  on public.patients for update
  using (owner_id = public.effective_owner_id());

-- Nunca deletar pacientes — apenas desativar (active = false)
-- Não criamos política de delete intencionalmente

-- ============================================================
-- APPOINTMENTS
-- ============================================================

create policy "appointments: ver consultas do owner"
  on public.appointments for select
  using (owner_id = public.effective_owner_id());

create policy "appointments: inserir consultas"
  on public.appointments for insert
  with check (owner_id = public.effective_owner_id());

create policy "appointments: atualizar consultas do owner"
  on public.appointments for update
  using (owner_id = public.effective_owner_id());

-- ============================================================
-- NURSING RECORDS — dado clínico sensível
-- Perfil restrito NÃO acessa prontuário
-- ============================================================

create policy "nursing_records: apenas admin acessa"
  on public.nursing_records for all
  using (
    owner_id = auth.uid()
    and (select role from public.profiles where id = auth.uid()) = 'admin'
  );

-- ============================================================
-- WOUNDS e WOUND_ASSESSMENTS — apenas admin
-- ============================================================

create policy "wounds: apenas admin acessa"
  on public.wounds for all
  using (
    owner_id = auth.uid()
    and (select role from public.profiles where id = auth.uid()) = 'admin'
  );

create policy "wound_assessments: apenas admin acessa"
  on public.wound_assessments for all
  using (
    owner_id = auth.uid()
    and (select role from public.profiles where id = auth.uid()) = 'admin'
  );

-- ============================================================
-- OSTOMIES e OSTOMY_ASSESSMENTS — apenas admin
-- ============================================================

create policy "ostomies: apenas admin acessa"
  on public.ostomies for all
  using (
    owner_id = auth.uid()
    and (select role from public.profiles where id = auth.uid()) = 'admin'
  );

create policy "ostomy_assessments: apenas admin acessa"
  on public.ostomy_assessments for all
  using (
    owner_id = auth.uid()
    and (select role from public.profiles where id = auth.uid()) = 'admin'
  );

-- ============================================================
-- UI_ASSESSMENTS e VOIDING_DIARY — apenas admin
-- ============================================================

create policy "ui_assessments: apenas admin acessa"
  on public.ui_assessments for all
  using (
    owner_id = auth.uid()
    and (select role from public.profiles where id = auth.uid()) = 'admin'
  );

create policy "voiding_diary: apenas admin acessa"
  on public.voiding_diary for all
  using (
    owner_id = auth.uid()
    and (select role from public.profiles where id = auth.uid()) = 'admin'
  );

-- ============================================================
-- CLINICAL PHOTOS — apenas admin, requer autorização
-- ============================================================

create policy "clinical_photos: apenas admin acessa"
  on public.clinical_photos for all
  using (
    owner_id = auth.uid()
    and (select role from public.profiles where id = auth.uid()) = 'admin'
  );

-- ============================================================
-- STORAGE — bucket de fotos clínicas
-- Executar no painel do Supabase Storage também
-- ============================================================

-- Criar bucket via painel: Storage → New bucket
-- Nome: clinical-photos
-- Acesso: Private (NÃO público)
-- Max file size: 10MB
-- Allowed MIME types: image/jpeg, image/png, image/webp

-- Política de storage (adaptar para o bucket)
-- insert: apenas usuários autenticados com role = admin
-- select: apenas o owner da foto
-- delete: apenas o owner da foto
