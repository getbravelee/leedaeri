-- 대리일지: Supabase SQL Editor에 통째로 붙여넣고 Run 하세요.
-- 사용자별로 근무(shifts)·가이드(guides)·경비(expenses) 문서를 JSON으로 저장합니다.

create table if not exists public.docs (
  user_id    uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  coll       text        not null check (coll in ('shifts','guides','expenses')),
  id         text        not null check (char_length(id) between 1 and 80),
  data       jsonb       not null check (octet_length(data::text) < 200000),
  updated_at timestamptz not null default now(),
  primary key (user_id, coll, id)
);

alter table public.docs enable row level security;

-- 로그인한 본인의 행만 읽고 쓸 수 있습니다. (익명 접근은 모두 차단)
drop policy if exists "docs_select_own" on public.docs;
drop policy if exists "docs_insert_own" on public.docs;
drop policy if exists "docs_update_own" on public.docs;
drop policy if exists "docs_delete_own" on public.docs;
create policy "docs_select_own" on public.docs for select to authenticated using ((select auth.uid()) = user_id);
create policy "docs_insert_own" on public.docs for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "docs_update_own" on public.docs for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "docs_delete_own" on public.docs for delete to authenticated using ((select auth.uid()) = user_id);

revoke all on public.docs from anon;
grant select, insert, update, delete on public.docs to authenticated;
