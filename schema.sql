-- PostgreSQL starter schema for the production backend.
-- Use a managed auth provider (e.g. Supabase Auth) for passwords; never store plaintext passwords.
create table profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null,
  role text not null check (role in ('admin','employee')),
  active boolean not null default true
);
create table customers (
  id uuid primary key default gen_random_uuid(),
  name text not null, contact text, phone text, email text, address text, notes text,
  created_by uuid references profiles(id), created_at timestamptz not null default now()
);
create table projects (
  id uuid primary key default gen_random_uuid(),
  project_number text unique not null, name text not null,
  customer_id uuid references customers(id), address text, contact_phone text,
  work_description text, created_by uuid references profiles(id),
  created_at timestamptz not null default now()
);
create table daily_plans (
  id uuid primary key default gen_random_uuid(), project_id uuid references projects(id),
  work_date date not null, team text, work_description text not null, notes text,
  created_by uuid references profiles(id), created_at timestamptz not null default now()
);
create table daily_reports (
  id uuid primary key default gen_random_uuid(), project_id uuid references projects(id),
  work_date date not null, completed_work text, notes text, handover text,
  created_by uuid references profiles(id), created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table material_entries (
  id uuid primary key default gen_random_uuid(), project_id uuid references projects(id),
  work_date date not null, material text not null, quantity text, supplier text, purpose text,
  created_by uuid references profiles(id), created_at timestamptz not null default now()
);
create table tool_entries (
  id uuid primary key default gen_random_uuid(), project_id uuid references projects(id),
  work_date date not null, tool text not null, quantity text, notes text,
  created_by uuid references profiles(id), created_at timestamptz not null default now()
);
create table report_photos (
  id uuid primary key default gen_random_uuid(),
  report_id uuid not null references daily_reports(id) on delete cascade,
  storage_path text not null, uploaded_by uuid references profiles(id),
  created_at timestamptz not null default now()
);
create table audit_log (
  id uuid primary key default gen_random_uuid(), actor_id uuid references profiles(id),
  entity_type text not null, entity_id uuid not null, action text not null,
  created_at timestamptz not null default now(), details jsonb
);
-- Production permissions should be enforced with Row Level Security:
-- employees: SELECT customers/projects/plans; INSERT own daily_reports/material_entries/tool_entries;
-- admins: full CRUD on customers/projects/plans and user-role administration.
