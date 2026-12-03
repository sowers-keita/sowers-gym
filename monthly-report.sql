-- sowers 月次レポート（スマホ用 report.html）のデータ置き場。2026-12-03
-- 読み書きできるのは木原さんのアカウントだけ（他のスタッフ・保護者・未ログインは何も見えない）
create table if not exists public.monthly_report (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.monthly_report enable row level security;
revoke all on public.monthly_report from anon;
grant select, insert, update on public.monthly_report to authenticated;
drop policy if exists monthly_report_owner on public.monthly_report;
create policy monthly_report_owner on public.monthly_report
  for all to authenticated
  using (auth.uid() = 'f2174d8b-aeb3-4d1e-8a2d-a34881b32fe0'::uuid)
  with check (auth.uid() = 'f2174d8b-aeb3-4d1e-8a2d-a34881b32fe0'::uuid);
