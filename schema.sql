-- ISPSC Cervantes BSED English Portal: starter PostgreSQL schema
-- Review with the campus ICT team and Data Protection Officer before production.
create extension if not exists pgcrypto;

create type public.portal_role as enum
('student','faculty','program_head','registrar','campus_admin');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete restrict,
  role public.portal_role not null,
  institutional_id text unique not null,
  full_name text not null,
  email text unique not null,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.academic_terms (
  id uuid primary key default gen_random_uuid(),
  academic_year text not null,
  semester text not null check (semester in ('1st Semester','2nd Semester','Summer')),
  is_current boolean not null default false,
  unique(academic_year, semester)
);

create table public.subjects (
  id uuid primary key default gen_random_uuid(),
  course_code text not null unique,
  description text not null,
  units numeric(4,1),
  curriculum_year integer not null default 2025,
  year_level integer not null check (year_level between 1 and 4),
  semester text not null check (semester in ('1st Semester','2nd Semester'))
);

create table public.student_records (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null unique references public.profiles(id),
  program text not null default 'BSED English',
  year_level integer not null check (year_level between 1 and 4),
  admission_academic_year text
);

create table public.faculty_records (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null unique references public.profiles(id),
  employment_type text not null check (employment_type in ('Full-time','Part-time'))
);

create table public.class_offerings (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references public.subjects(id),
  term_id uuid not null references public.academic_terms(id),
  faculty_profile_id uuid not null references public.profiles(id),
  section_name text not null,
  created_at timestamptz not null default now()
);

create table public.enrollments (
  id uuid primary key default gen_random_uuid(),
  student_record_id uuid not null references public.student_records(id),
  offering_id uuid not null references public.class_offerings(id),
  enrollment_status text not null default 'Enrolled',
  unique(student_record_id, offering_id)
);

create table public.grades (
  id uuid primary key default gen_random_uuid(),
  enrollment_id uuid not null unique references public.enrollments(id),
  prelim numeric(4,2),
  midterm numeric(4,2),
  final numeric(4,2),
  official_grade numeric(4,2),
  status text not null default 'Draft'
    check (status in ('Draft','Submitted','Program Head Reviewed','Registrar Approved','Released','Correction Requested')),
  encoded_by uuid references public.profiles(id),
  reviewed_by uuid references public.profiles(id),
  approved_by uuid references public.profiles(id),
  released_at timestamptz,
  updated_at timestamptz not null default now()
);

create table public.grade_audit (
  id uuid primary key default gen_random_uuid(),
  grade_id uuid not null references public.grades(id),
  changed_by uuid not null references public.profiles(id),
  action text not null,
  old_values jsonb,
  new_values jsonb,
  created_at timestamptz not null default now()
);

create table public.announcements (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  body text not null,
  audience text not null default 'BSED English',
  published boolean not null default false,
  created_by uuid not null references public.profiles(id),
  created_at timestamptz not null default now()
);

-- Enable RLS. Production policies must be added and tested before inserting real data.
alter table public.profiles enable row level security;
alter table public.academic_terms enable row level security;
alter table public.subjects enable row level security;
alter table public.student_records enable row level security;
alter table public.faculty_records enable row level security;
alter table public.class_offerings enable row level security;
alter table public.enrollments enable row level security;
alter table public.grades enable row level security;
alter table public.grade_audit enable row level security;
alter table public.announcements enable row level security;

-- Intentionally no permissive policies are included: deny-by-default until
-- institution-specific access policies and server-side approval functions are reviewed.
