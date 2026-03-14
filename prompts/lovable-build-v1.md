# Prompt v1 — Primeiro Build no Lovable
# Cole este texto exato no Lovable para o primeiro build

---

Build a production-oriented MVP web application for Brazilian Stomal Therapy nurses (Enfermeiros Estomaterapeutas). This is NOT a prototype — it must have clean architecture, maintainable code, and a solid foundation for future iteration.

## Stack requirements
- Next.js 14 with App Router
- TypeScript (strict mode)
- Tailwind CSS
- Supabase for database, auth, and storage (use @supabase/ssr package for App Router compatibility)
- Ready for Vercel deployment
- Language: Portuguese Brazilian (all UI text, labels, messages)

## Critical architecture rules
- Use @supabase/ssr (NOT @supabase/auth-helpers-nextjs — that package is deprecated)
- Create separate Supabase client utilities:
  - lib/supabase/client.ts → for Client Components (use client)
  - lib/supabase/server.ts → for Server Components and Server Actions
- Mark all interactive components with "use client" explicitly
- Keep components modular: separate UI, data access, and business logic
- Use TypeScript types generated from the database schema (types/database.ts)
- No hardcoded business rules — use constants or config files
- No hardcoded secrets or environment values

## Environment variables needed
```
NEXT_PUBLIC_SUPABASE_URL
NEXT_PUBLIC_SUPABASE_ANON_KEY
NEXT_PUBLIC_APP_URL
```

## Application overview
Clinical mini-ERP for autonomous Stomal Therapy nurses in Brazil. Covers three clinical areas: wounds (feridas), ostomies (estomias), and urinary incontinence (incontinência urinária).

## Main user roles
- **Admin** (enfermeiro titular): full access to all clinical data, scheduling, and financial
- **Restricted** (secretária/auxiliar): access to schedule and patient registration only — NO clinical data

## Authentication flow
- Email + password registration and login
- After registration, user is redirected to complete their professional profile (COREN number, state, phone)
- Protected routes: all /dashboard/* requires authenticated session
- Role-based access: check profile.role before showing clinical data

## Database entities (already created in Supabase — DO NOT recreate)
The following tables exist in Supabase with RLS enabled:
- profiles (extends auth.users)
- patients
- appointments
- nursing_records
- wounds + wound_assessments
- ostomies + ostomy_assessments
- ui_assessments + voiding_diary
- clinical_photos

## Pages to create

### Public pages
- /login — email + password login form
- /register — registration form (name, email, password)
- /forgot-password — password reset request
- /update-password — new password form (for reset flow)

### Onboarding (after first login)
- /onboarding — complete professional profile (COREN, state, phone, city)

### Dashboard (authenticated, all roles)
- /dashboard — home with today's appointments summary and quick stats
- /dashboard/agenda — weekly calendar view of appointments
- /dashboard/agenda/nova — create new appointment
- /dashboard/pacientes — patient list with search
- /dashboard/pacientes/novo — new patient form
- /dashboard/pacientes/[id] — patient detail with clinical history tabs

### Clinical (admin only)
- /dashboard/pacientes/[id]/prontuario/novo — new nursing record (full Processo de Enfermagem form)
- /dashboard/pacientes/[id]/feridas — wound list for patient
- /dashboard/pacientes/[id]/feridas/nova — register new wound
- /dashboard/pacientes/[id]/feridas/[woundId] — wound detail with photo timeline
- /dashboard/pacientes/[id]/estomias — ostomy list
- /dashboard/pacientes/[id]/estomias/nova — register new ostomy
- /dashboard/pacientes/[id]/incontinencia — UI assessments

### Financial (admin only)
- /dashboard/financeiro — monthly revenue summary, payment status list

### Settings
- /dashboard/configuracoes — edit professional profile

## Key UI requirements
- Responsive design (mobile-first — nurses often work on tablets or phones)
- Clean, clinical aesthetic: white backgrounds, subtle borders, readable typography
- Sidebar navigation for desktop, bottom tab bar for mobile
- Patient cards should show: name, last appointment date, primary clinical area (badge)
- Wound assessment form must include: dimensions (length/width/depth in cm), wound bed type (dropdown), exudate (dropdown), pain score (0-10 slider), dressing used (text)
- Photo upload: drag-and-drop or camera capture, preview before saving, upload to Supabase Storage bucket 'clinical-photos'

## Forms with validation
- All required fields clearly marked
- Brazilian CPF format validation (XXX.XXX.XXX-XX)
- Phone format: (XX) XXXXX-XXXX
- Date fields: use Brazilian date format (DD/MM/YYYY) in display, ISO in database
- COREN: text field (formats vary by state)

## Non-goals — DO NOT build
- Payment processing (Stripe/Kirvano)
- NF-e / invoice generation
- AI features (OpenAI)
- Telemedicine / video calls
- Mobile native app
- Anything not listed in the pages above

## Output expectations
- Full-stack scaffold with all listed pages
- Auth flow working end-to-end
- Database-connected CRUD for patients and appointments
- Role-based access working for clinical pages
- Responsive UI with sidebar navigation
- Clear file structure following Next.js App Router conventions
- Ready for GitHub sync and Vercel deployment
- TypeScript types for all database entities

---
# FIM DO PROMPT — Cole tudo acima no Lovable
