-- Citizen Link schema (Supabase/PostgreSQL)

create extension if not exists pgcrypto;

create table if not exists wards (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  created_at timestamptz not null default now()
);

create table if not exists profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  phone text,
  role text not null check (role in ('leader', 'office_staff', 'local_leader', 'citizen')),
  ward_id uuid references wards(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists issues (
  id uuid primary key default gen_random_uuid(),
  citizen_id uuid not null references profiles(id),
  ward_id uuid not null references wards(id),
  title text not null,
  description text not null,
  status text not null check (status in ('submitted', 'assigned', 'in_progress', 'resolved', 'closed')) default 'submitted',
  assigned_by uuid references profiles(id),
  assigned_to uuid references profiles(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  closed_at timestamptz
);

create table if not exists issue_assignments (
  id uuid primary key default gen_random_uuid(),
  issue_id uuid not null references issues(id) on delete cascade,
  assigned_by uuid not null references profiles(id),
  assigned_to uuid not null references profiles(id),
  assignee_role text not null check (assignee_role in ('office_staff', 'local_leader')),
  note text,
  created_at timestamptz not null default now()
);

create table if not exists issue_status_history (
  id uuid primary key default gen_random_uuid(),
  issue_id uuid not null references issues(id) on delete cascade,
  from_status text not null,
  to_status text not null,
  changed_by uuid not null references profiles(id),
  changed_at timestamptz not null default now(),
  comment text
);

create table if not exists issue_comments (
  id uuid primary key default gen_random_uuid(),
  issue_id uuid not null references issues(id) on delete cascade,
  author_id uuid not null references profiles(id),
  message text not null,
  is_internal boolean not null default false,
  created_at timestamptz not null default now()
);

create index if not exists idx_profiles_role on profiles(role);
create index if not exists idx_profiles_ward_id on profiles(ward_id);
create index if not exists idx_issues_citizen_id on issues(citizen_id);
create index if not exists idx_issues_ward_id on issues(ward_id);
create index if not exists idx_issues_status on issues(status);
create index if not exists idx_issues_assigned_to on issues(assigned_to);
create index if not exists idx_issue_assignments_issue_id on issue_assignments(issue_id);
create index if not exists idx_issue_status_history_issue_id on issue_status_history(issue_id);

-- Recommended: implement RLS policies per role in Supabase dashboard or migration.
-- Rules to enforce:
-- 1) citizens can insert and read only their own issues.
-- 2) local leaders can read only issues in their ward.
-- 3) office staff can read all issues, but cannot set status='closed'.
-- 4) only issue owner citizen can move resolved -> closed.
-- 5) no delete policy for issues.
