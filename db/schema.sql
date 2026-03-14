-- ============================================================
-- ESTOMA MVP — Schema SQL
-- Supabase / PostgreSQL
-- Região: sa-east-1 (São Paulo)
-- Executar no SQL Editor do Supabase
-- ============================================================

-- Extensões necessárias
create extension if not exists "uuid-ossp";
create extension if not exists "pgcrypto";

-- ============================================================
-- PERFIS DE USUÁRIO
-- Extende auth.users do Supabase
-- ============================================================

create table public.profiles (
  id uuid references auth.users(id) on delete cascade primary key,
  full_name text not null,
  coren text,                          -- número do COREN
  coren_state char(2),                 -- estado do COREN (ex: SP)
  specialization text default 'Estomaterapia',
  phone text,
  address_street text,
  address_city text,
  address_state char(2),
  address_zip text,
  bio text,
  avatar_url text,
  plan text not null default 'trial',  -- trial, monthly, annual
  plan_expires_at timestamptz,
  role text not null default 'admin',  -- admin, restricted
  owner_id uuid references public.profiles(id), -- para perfis restritos
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

comment on table public.profiles is 'Perfis dos enfermeiros. Extende auth.users.';
comment on column public.profiles.role is 'admin = acesso total | restricted = agenda e cadastro apenas';
comment on column public.profiles.owner_id is 'Para perfil restrito: referencia o admin que criou';

-- ============================================================
-- PACIENTES
-- ============================================================

create table public.patients (
  id uuid default uuid_generate_v4() primary key,
  owner_id uuid not null references public.profiles(id) on delete cascade,
  full_name text not null,
  cpf text,
  birth_date date,
  sex text check (sex in ('M', 'F', 'outro', 'nao_informado')),
  phone text,
  phone_secondary text,
  email text,
  address_street text,
  address_city text,
  address_state char(2),
  address_zip text,
  health_plan text,                    -- convênio
  health_plan_number text,
  referring_physician text,            -- médico de referência
  referring_physician_crm text,
  notes text,                          -- observações gerais
  active boolean not null default true,
  image_authorization_signed boolean not null default false,
  image_authorization_date timestamptz,
  image_authorization_ip text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

comment on table public.patients is 'Cadastro de pacientes. Dado sensível LGPD art.11.';
comment on column public.patients.owner_id is 'Enfermeiro responsável pelo paciente';

-- ============================================================
-- CONSULTAS / AGENDAMENTOS
-- ============================================================

create table public.appointments (
  id uuid default uuid_generate_v4() primary key,
  owner_id uuid not null references public.profiles(id) on delete cascade,
  patient_id uuid not null references public.patients(id) on delete cascade,
  scheduled_at timestamptz not null,
  duration_minutes integer not null default 60,
  location text,                       -- endereço de atendimento ou 'domiciliar'
  type text not null default 'consulta' check (type in ('consulta', 'retorno', 'curativo', 'avaliacao', 'visita_domiciliar')),
  status text not null default 'agendada' check (status in ('agendada', 'realizada', 'cancelada', 'nao_compareceu')),
  cancellation_reason text,
  value_charged numeric(10,2),
  payment_method text check (payment_method in ('pix', 'dinheiro', 'cartao_credito', 'cartao_debito', 'convenio', 'outro')),
  payment_status text not null default 'pendente' check (payment_status in ('pendente', 'pago', 'isento')),
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

comment on table public.appointments is 'Consultas e agendamentos vinculados a pacientes.';

-- ============================================================
-- PRONTUÁRIO — EVOLUÇÕES DE ENFERMAGEM
-- Seguindo o Processo de Enfermagem (COFEN 754/2024)
-- ============================================================

create table public.nursing_records (
  id uuid default uuid_generate_v4() primary key,
  appointment_id uuid references public.appointments(id) on delete set null,
  patient_id uuid not null references public.patients(id) on delete cascade,
  owner_id uuid not null references public.profiles(id) on delete cascade,
  record_date timestamptz not null default now(),
  clinical_area text not null check (clinical_area in ('ferida', 'estomia', 'incontinencia', 'geral')),

  -- Processo de Enfermagem
  anamnesis text,                      -- Histórico / Anamnese
  physical_exam text,                  -- Exame físico
  nursing_diagnosis text,              -- Diagnóstico de enfermagem (NANDA)
  nursing_plan text,                   -- Planejamento / Prescrição
  nursing_evolution text,              -- Evolução de enfermagem
  outcome text,                        -- Resultado/desfecho

  -- Campos estruturados gerais
  vital_signs jsonb,                   -- { pa, fc, temp, spo2, peso }
  pain_score integer check (pain_score between 0 and 10),
  general_condition text check (general_condition in ('otimo', 'bom', 'regular', 'ruim', 'critico')),

  signed_at timestamptz,               -- momento de assinatura/finalização
  is_draft boolean not null default true,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

comment on table public.nursing_records is 'Prontuário eletrônico seguindo COFEN 754/2024. Dado sensível LGPD.';

-- ============================================================
-- FERIDAS
-- ============================================================

create table public.wounds (
  id uuid default uuid_generate_v4() primary key,
  patient_id uuid not null references public.patients(id) on delete cascade,
  owner_id uuid not null references public.profiles(id) on delete cascade,
  label text not null,                 -- nome da ferida (ex: "Úlcera venosa MIE")
  wound_type text,                     -- tipo: ulcera_venosa, ulcera_arterial, upp, lesao_por_friccao, etc.
  location text,                       -- localização anatômica
  onset_date date,                     -- data de surgimento
  etiology text,                       -- etiologia
  status text not null default 'ativa' check (status in ('ativa', 'cicatrizada', 'amputada', 'encaminhada')),
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Avaliações sequenciais da ferida
create table public.wound_assessments (
  id uuid default uuid_generate_v4() primary key,
  wound_id uuid not null references public.wounds(id) on delete cascade,
  nursing_record_id uuid references public.nursing_records(id) on delete set null,
  owner_id uuid not null references public.profiles(id) on delete cascade,
  assessed_at timestamptz not null default now(),

  -- Dimensões
  length_cm numeric(6,2),
  width_cm numeric(6,2),
  depth_cm numeric(6,2),
  area_cm2 numeric(8,2),               -- calculado: comprimento × largura

  -- Avaliação clínica
  wound_bed text,                      -- leito: granulacao, esfacelo, necrose_seca, necrose_umida
  edges text,                          -- bordas: regulares, irregulares, solapadas, hiperqueratose
  perilesional_skin text,              -- perilesional: integra, macerada, eritematosa, calosa
  exudate_amount text check (exudate_amount in ('ausente', 'escasso', 'moderado', 'abundante')),
  exudate_type text,                   -- seroso, serossanguinolento, sanguinolento, purulento
  odor text check (odor in ('ausente', 'leve', 'moderado', 'forte')),
  pain_score integer check (pain_score between 0 and 10),
  signs_of_infection boolean default false,
  infection_signs text,

  -- Tratamento
  dressing_used text,                  -- cobertura utilizada
  dressing_change_frequency text,
  treatment_notes text,

  notes text,
  created_at timestamptz not null default now()
);

comment on table public.wounds is 'Feridas cadastradas por paciente.';
comment on table public.wound_assessments is 'Avaliações sequenciais de cada ferida.';

-- ============================================================
-- ESTOMIAS
-- ============================================================

create table public.ostomies (
  id uuid default uuid_generate_v4() primary key,
  patient_id uuid not null references public.patients(id) on delete cascade,
  owner_id uuid not null references public.profiles(id) on delete cascade,
  label text not null,
  ostomy_type text not null,           -- colostomia, ileostomia, urostomia, traqueostomia, gastrostomia
  location text,                       -- localização anatômica
  surgery_date date,
  etiology text,
  status text not null default 'ativa' check (status in ('ativa', 'revertida', 'complicada')),
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.ostomy_assessments (
  id uuid default uuid_generate_v4() primary key,
  ostomy_id uuid not null references public.ostomies(id) on delete cascade,
  nursing_record_id uuid references public.nursing_records(id) on delete set null,
  owner_id uuid not null references public.profiles(id) on delete cascade,
  assessed_at timestamptz not null default now(),

  -- Avaliação do estoma
  stoma_shape text,                    -- circular, oval, irregular
  stoma_size_mm integer,
  stoma_color text,                    -- rosado, vermelho, palido, escuro
  stoma_height text,                   -- plano, protruso, retraido
  stoma_mucosa text,

  -- Pele periestomia
  peristomal_skin text check (peristomal_skin in ('integra', 'eritematosa', 'lesionada', 'hiperplasia', 'retração')),
  peristomal_skin_notes text,

  -- Débito
  output_consistency text,             -- liquido, pastoso, formado
  output_amount text check (output_amount in ('escasso', 'moderado', 'abundante')),
  output_color text,
  odor text check (odor in ('ausente', 'leve', 'moderado', 'forte')),

  -- Equipamento
  current_equipment text,              -- marca/modelo da bolsa atual
  equipment_brand text,
  flange_size_mm integer,
  adhesive_type text,
  equipment_change_frequency text,

  -- Orientações
  patient_guidance text,
  self_care_assessment text check (self_care_assessment in ('independente', 'supervisao', 'parcialmente_dependente', 'dependente')),

  notes text,
  created_at timestamptz not null default now()
);

-- ============================================================
-- INCONTINÊNCIA URINÁRIA
-- ============================================================

create table public.ui_assessments (
  id uuid default uuid_generate_v4() primary key,
  patient_id uuid not null references public.patients(id) on delete cascade,
  nursing_record_id uuid references public.nursing_records(id) on delete set null,
  owner_id uuid not null references public.profiles(id) on delete cascade,
  assessed_at timestamptz not null default now(),

  -- Avaliação inicial
  ui_type text,                        -- esforco, urgencia, mista, transbordamento, funcional
  onset text,                          -- quando iniciou
  frequency_per_day integer,
  nocturia integer,                    -- episódios noturnos
  urgency boolean,
  pad_use boolean,
  pads_per_day integer,

  -- Sintomas associados
  dysuria boolean,
  hematuria boolean,
  urinary_tract_infections boolean,
  uti_frequency text,

  -- Fatores de risco
  risk_factors text[],                 -- ['obesidade', 'menopausa', 'prostatectomia', ...]

  -- Plano terapêutico
  therapeutic_plan text,
  exercises_prescribed text,           -- ex: exercícios de Kegel
  behavioral_guidelines text,
  physician_prescribed_meds text,      -- não prescrever medicamentos
  follow_up_date date,

  notes text,
  created_at timestamptz not null default now()
);

-- Diário miccional
create table public.voiding_diary (
  id uuid default uuid_generate_v4() primary key,
  patient_id uuid not null references public.patients(id) on delete cascade,
  owner_id uuid not null references public.profiles(id) on delete cascade,
  recorded_at timestamptz not null,
  entry_type text not null check (entry_type in ('miccao', 'ingestao', 'perda')),
  volume_ml integer,
  urgency_score integer check (urgency_score between 0 and 3),
  leak boolean default false,
  trigger text,
  notes text,
  created_at timestamptz not null default now()
);

-- ============================================================
-- FOTOS CLÍNICAS
-- ============================================================

create table public.clinical_photos (
  id uuid default uuid_generate_v4() primary key,
  owner_id uuid not null references public.profiles(id) on delete cascade,
  patient_id uuid not null references public.patients(id) on delete cascade,
  related_type text not null check (related_type in ('wound', 'ostomy', 'ui', 'general')),
  related_id uuid not null,            -- wound_assessment.id ou ostomy_assessment.id
  storage_path text not null,          -- caminho no Supabase Storage
  storage_bucket text not null default 'clinical-photos',
  file_name text,
  file_size integer,
  mime_type text,
  caption text,
  taken_at timestamptz not null default now(),
  authorization_confirmed boolean not null default false,
  created_at timestamptz not null default now()
);

comment on table public.clinical_photos is 'Fotos clínicas. Requer autorização de imagem do paciente.';

-- ============================================================
-- ÍNDICES
-- ============================================================

create index idx_patients_owner on public.patients(owner_id);
create index idx_appointments_owner on public.appointments(owner_id);
create index idx_appointments_patient on public.appointments(patient_id);
create index idx_appointments_scheduled on public.appointments(scheduled_at);
create index idx_nursing_records_patient on public.nursing_records(patient_id);
create index idx_wounds_patient on public.wounds(patient_id);
create index idx_wound_assessments_wound on public.wound_assessments(wound_id);
create index idx_ostomies_patient on public.ostomies(patient_id);
create index idx_ostomy_assessments_ostomy on public.ostomy_assessments(ostomy_id);
create index idx_clinical_photos_patient on public.clinical_photos(patient_id);
create index idx_clinical_photos_related on public.clinical_photos(related_type, related_id);

-- ============================================================
-- TRIGGER: updated_at automático
-- ============================================================

create or replace function public.handle_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger set_updated_at before update on public.profiles
  for each row execute function public.handle_updated_at();

create trigger set_updated_at before update on public.patients
  for each row execute function public.handle_updated_at();

create trigger set_updated_at before update on public.appointments
  for each row execute function public.handle_updated_at();

create trigger set_updated_at before update on public.nursing_records
  for each row execute function public.handle_updated_at();

create trigger set_updated_at before update on public.wounds
  for each row execute function public.handle_updated_at();

create trigger set_updated_at before update on public.ostomies
  for each row execute function public.handle_updated_at();

-- ============================================================
-- TRIGGER: criar perfil automaticamente ao registrar usuário
-- ============================================================

create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, full_name)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'full_name', new.email)
  );
  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();
