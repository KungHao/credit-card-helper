-- 信用卡小幫手：多裝置同步資料表
-- 與記帳網站共用同一個 Supabase 專案，在 SQL Editor 執行一次即可。
--
-- 權限模型：資料表本身不開放給 anon / authenticated，
-- 只能透過「必須帶同步代碼」的兩個函式存取單一資料。
-- 同步代碼為 16 碼隨機字串，等同密碼：知道代碼的人可以查看和更新
-- 該份卡片清單（銀行、卡名、繳款日），請勿公開代碼或同步連結，
-- 也不要在網站裡存放完整卡號等敏感資料。

create table if not exists public.card_profiles (
  code text primary key check (char_length(code) >= 12),
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.card_profiles enable row level security;

revoke all on table public.card_profiles from anon, authenticated;

create or replace function public.get_card_profile(p_code text)
returns table (data jsonb, updated_at timestamptz)
language sql
security definer
set search_path = public
as $$
  select cp.data, cp.updated_at
  from public.card_profiles cp
  where cp.code = upper(trim(p_code));
$$;

create or replace function public.upsert_card_profile(
  p_code text,
  p_data jsonb,
  p_updated_at timestamptz
)
returns void
language sql
security definer
set search_path = public
as $$
  insert into public.card_profiles (code, data, updated_at)
  values (upper(trim(p_code)), p_data, p_updated_at)
  on conflict (code) do update
    set data = excluded.data,
        updated_at = excluded.updated_at
    where public.card_profiles.updated_at < excluded.updated_at;
$$;

revoke all on function public.get_card_profile(text) from public;
revoke all on function public.upsert_card_profile(text, jsonb, timestamptz) from public;
grant execute on function public.get_card_profile(text) to anon, authenticated;
grant execute on function public.upsert_card_profile(text, jsonb, timestamptz) to anon, authenticated;
