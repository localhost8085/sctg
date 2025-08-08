create extension if not exists pgcrypto;

create table if not exists package (
  id uuid primary key default gen_random_uuid(),
  ecosystem text not null,
  name text not null,
  latest_version text,
  repo_url text,
  last_release_at timestamptz,
  unique (ecosystem, name)
);

create table if not exists metric_snapshot (
  package_id uuid references package(id) on delete cascade,
  ts timestamptz not null default now(),
  vulns_known int default 0,
  stars int,
  forks int,
  open_issues int,
  ci_status text,
  test_coverage numeric,
  primary key (package_id, ts)
);

create table if not exists score (
  package_id uuid references package(id) on delete cascade,
  ts timestamptz not null default now(),
  risk_score numeric not null,
  explanation jsonb,
  primary key (package_id, ts)
);
