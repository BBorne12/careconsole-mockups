-- Ai Abe note evaluation: where rater submissions are stored.
-- Run once in the Supabase SQL editor of the project the pages point to
-- (see SUPABASE_URL in aiabe-evaluator.html and aiabe-results.html).
--
-- One row per "Submit" click. `rows` holds that rater's scores as an array of
-- objects with the same fields as the CSV export (one object per run).
-- The results page keeps the newest score for each rater and run.
--
-- Access: anyone with the public (publishable/anon) key can add a submission
-- and read submissions, but nobody can change or delete one from the browser.
-- Only synthetic test data belongs here: no patient information.

create table if not exists public.aiabe_submissions (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  rater_id text not null check (char_length(rater_id) between 1 and 64),
  rater_type text not null check (rater_type in ('TEST', 'AM', 'AMC_VARN', 'AMC_RN', 'AFS_NC', 'AFS_C', 'HCP')),
  runs_scored int not null default 0,
  runs_complete int not null default 0,
  app_version text check (char_length(app_version) <= 32),
  rows jsonb not null check (jsonb_typeof(rows) = 'array' and octet_length(rows::text) < 500000)
);

alter table public.aiabe_submissions enable row level security;

drop policy if exists "anyone can submit scores" on public.aiabe_submissions;
create policy "anyone can submit scores" on public.aiabe_submissions
  for insert to anon, authenticated with check (true);

drop policy if exists "anyone can read scores" on public.aiabe_submissions;
create policy "anyone can read scores" on public.aiabe_submissions
  for select to anon, authenticated using (true);

grant select, insert on public.aiabe_submissions to anon, authenticated;

-- 2026-12-17: added rater types AMC VA RN, AMC non-VA RN, AFS non-clinical, AFS clinical.
-- Run this on a table created before that date:
alter table public.aiabe_submissions drop constraint if exists aiabe_submissions_rater_type_check;
alter table public.aiabe_submissions add constraint aiabe_submissions_rater_type_check
  check (rater_type in ('TEST', 'AM', 'AMC_VARN', 'AMC_RN', 'AFS_NC', 'AFS_C', 'HCP'));
