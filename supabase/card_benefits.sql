-- 信用卡優惠目錄：公開唯讀，寫入只能透過 Supabase 後台
create table if not exists public.card_benefits (
  bank text not null,
  name text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (bank, name)
);
alter table public.card_benefits enable row level security;
revoke all on table public.card_benefits from anon, authenticated;
grant select on table public.card_benefits to anon, authenticated;
drop policy if exists "card_benefits public read" on public.card_benefits;
create policy "card_benefits public read" on public.card_benefits
  for select to anon, authenticated using (true);
insert into public.card_benefits (bank,name,data,updated_at) values ('國泰世華銀行','CUBE 卡','{"name":"CUBE 卡","best":["機票/旅遊平台當天切「趣旅行」3%（指定航空、Trip.com、Agoda、易遊網等）","指定通路切對方案 2–3.3% 小樹點"],"channels":"每日切換權益方案（趣旅行/樂饗購/玩數位/集精選），沒切只有 0.3%","cap":"指定消費大致無上限","cond":"刷之前當天先在 CUBE App 切方案","expiry":"2026-12-31","scores":{"一般消費":[0.3,"沒切方案僅 0.3%"],"機票/旅遊平台":[3,"切趣旅行 3%"]}}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('台北富邦銀行','Costco 聯名卡','{"name":"Costco 聯名卡","best":["Costco 店內 2%、線上 3% 好多金無上限","登錄後國外實體最高 5%（上限 600/月）"],"channels":"Costco、自助加油 3%、指定航空/旅行社/免稅登錄後 3%","cap":"海外加碼上限 600 好多金/月，每月 1 日登錄限量","cond":"海外加碼需登錄；好多金折抵會費或店內消費（限 1–2 月）","expiry":"店內/線上至 2027-12-31；海外加碼至 2026-12-31","scores":{"一般消費":[1,"店外 1%"],"Costco":[3,"線上 3%／店內 2%"],"海外消費":[5,"登錄後最高 5%，上限 600/月"],"機票/旅遊平台":[3,"指定航空/旅行社登錄後 3%"]}}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('台北富邦銀行','J 卡','{"name":"J 卡"}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('兆豐銀行','Mega One 一卡通聯名卡','{"name":"Mega One 一卡通聯名卡","best":["海外 2.88% 無上限，登錄後最高 4%","國內一般 1%、保費 1% 無上限或 12 期 0 利率"],"channels":"海外、國內指定通路登錄加 1% 最高 2%、保險","cap":"海外加碼有上限（約月刷 2 萬內吃滿）","cond":"需電子帳單＋自動扣繳＋逐月登錄「優惠自由選」","expiry":"2026-12-31","scores":{"一般消費":[1,"國內 1%"],"海外消費":[2.88,"2.88% 無上限，登錄最高 4%"],"保險":[1,"1% 無上限或 12 期 0 利率"]}}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('永豐銀行','DAWAY 御璽卡','{"name":"DAWAY 御璽卡","best":["LINE Pay 國內 2%、國外 4%（DAWAY GO）","國外基礎 2.5% LINE POINTS 無上限"],"channels":"LINE Pay 綁定消費","cap":"DAWAY GO 加碼上限 300 點/帳單週期","cond":"需升等 DAWAY GO（自動扣繳＋電子帳單＋投資屬性問券）並綁台灣 LINE Pay","expiry":"加碼至 2026-12-31","scores":{"一般消費":[0.5,"國內 0.5%"],"LINE Pay":[2,"DAWAY GO 2%，有上限"],"海外消費":[2.5,"基礎 2.5% 無上限，GO 綁 LINE Pay 4% 有上限"]}}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('永豐銀行','現金回饋 Green 悠遊鈦商卡','{"name":"現金回饋 Green 悠遊鈦商卡","best":["悠遊卡自動加值/悠遊付最高 5%","國內 1%、國外 2% 現金回饋無上限"],"channels":"悠遊付、悠遊卡自動加值、綠色通路","cap":"4% 加碼上限 300 元/期（約刷 7,500）","cond":"需電子帳單＋自動扣繳；自動加值加碼可能限新戶","expiry":"2026-12-31","scores":{"一般消費":[1,"國內 1%"],"海外消費":[2,"國外 2%"],"悠遊卡加值":[5,"最高 5%，上限 300/期"]}}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('永豐銀行','SPORT 悠遊鈦商卡','{"name":"SPORT 悠遊鈦商卡","best":["運動達標後 Apple Pay 等指定支付最高 5%","健身房、藥妝、Steam/App Store 指定通路最高 5%"],"channels":"Apple/Google/Samsung/Garmin Pay、運動健身、醫藥保健、電競娛樂","cap":"前 5,000 元 5%、5,000–10,000 元 4%，每月最多約 450 豐點","cond":"電子帳單＋永豐帳戶自扣＋DACARD 同步，月達 10,000 大卡或 Apple Watch 畫圈 10 次；全聯/超商 0%","expiry":"2026-12-31","scores":{"一般消費":[2,"達標後 2%（上限 50 點/月），未達標 1%"],"Apple Pay":[5,"達標後最高 5%，月刷 1 萬內"],"藥妝/運動":[5,"達標後最高 5%，月刷 1 萬內"]}}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('台新銀行','Richart 卡','{"name":"Richart 卡","best":["切「Pay著刷」台新Pay 3.8%、LINE Pay 2.3%","切「玩旅刷」海外/機票/旅遊平台 3.3%，「Chill刷」指定餐飲手搖最高 10%"],"channels":"每日切換方案：Pay著刷/天天刷/大筆刷/好饗刷/數趣刷/玩旅刷/假日刷/Chill刷","cap":"加碼消費以永久信用額度+30萬為限，實務上近無上限","cond":"需台新帳戶自動扣繳才享完整回饋（未設定最高 1.3%）；每日限切換一次，當日以最後方案計算","expiry":"主要方案至 2027-12-31；Chill刷至 2026-12-31","scores":{"一般消費":[0.3,"沒切方案 0.3%，假日刷 2%"],"LINE Pay":[2.3,"切Pay著刷 2.3%"],"海外消費":[3.3,"切玩旅刷 3.3%"],"機票/旅遊平台":[3.3,"切玩旅刷 3.3%（Agoda/Trip.com/航空）"],"保險":[1.3,"保費一次付清 1.3%，需登錄"]}}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('台新銀行','@GoGo 卡','{"name":"@GoGo 卡"}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('台新銀行','街口卡','{"name":"街口卡"}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('玉山銀行','U Bear 卡','{"name":"U Bear 卡","best":["網路消費最高 3%（加碼上限 150 元/期，約刷 7,500 內）","指定數位訂閱 Netflix/ChatGPT/Gemini/Steam 等最高 10%（上限 100 元/期）"],"channels":"網購、指定數位訂閱平台","cap":"網購加碼 150 元/期、訂閱加碼 100 元/期","cond":"帳單e化＋玉山帳戶自動扣繳，基本回饋才有 1%（只做一項 0.5%）","expiry":"2027-02-28","scores":{"一般消費":[1,"國內外 1% 無上限（需e化+自扣）"],"海外消費":[1,"國外一般 1%"]}}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('玉山銀行','Unicard','{"name":"Unicard","best":["百大指定消費：簡單選 3%、任意選（自選8家）3.5%、UP選 4.5%","一般消費 1% 無上限"],"channels":"百大指定：行動支付、電商、百貨、餐飲、交通、航空旅遊、海外實體等，玉山Wallet切換","cap":"加碼上限簡單/任意選 1,000 點/月、UP選 5,000 點/月","cond":"帳單e化＋玉山帳戶自動扣繳一般消費才有 1%；UP選需完成任務或 149 點訂閱","expiry":"2026-12-31","scores":{"一般消費":[1,"1% 無上限（需e化+自扣）"],"海外消費":[3,"百大海外實體簡單選 3%，任意選 3.5%/UP選 4.5%"],"機票/旅遊平台":[3,"百大航空旅遊簡單選 3%，任意選 3.5%/UP選 4.5%"]}}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('玉山銀行','Pi 拍錢包信用卡','{"name":"Pi 拍錢包信用卡"}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('中國信託銀行','uniopen 聯名卡','{"name":"uniopen 聯名卡","best":["國外實體最高 11%（2%+1%無上限，8%加碼上限 500 點/月，約刷 6,250 內）","統一集團最高 11%（7-11/康是美/星巴克等，踩點任務+icash Pay加碼）"],"channels":"統一企業集團、國外實體商店、icash Pay","cap":"各項加碼上限 500 點/月（icash Pay加碼 150 點/月）","cond":"踩點/icash加碼需單筆滿 199 元；回饋為 OPENPOINT","expiry":"2026-12-31","scores":{"一般消費":[1,"國內 1% 無上限，綁icash Pay滿199加碼4%有上限"],"海外消費":[11,"國外實體最高 11%，8%加碼上限 500/月"],"藥妝/運動":[3,"康是美統一集團 3%，踩點/icash可再加碼"]}}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();
insert into public.card_benefits (bank,name,data,updated_at) values ('聯邦銀行','吉鶴卡','{"name":"吉鶴卡","best":["日幣消費 2.5% 現金回饋無上限","日本 Apple/Google Pay 登錄加碼，合計最高 5%；日本指定商店最高 8%"],"channels":"日本實體、國內指定日系名店最高 5%（含一般1%）","cap":"日本行動支付加碼上限 600 元/月、指定商店加碼上限 600 元/活動期間","cond":"日本行動支付加碼需登錄且單筆滿 NT$100；前月帳單滿 3 萬再加 1%","expiry":"加碼活動至 2026-12-31","scores":{"一般消費":[1,"國內 1% 無上限"],"海外消費":[2.5,"日幣 2.5% 無上限，日本行動支付最高 5%"]}}'::jsonb, now())
on conflict (bank,name) do update set data=excluded.data, updated_at=now();

-- 管理員密鑰（只存雜湊）與優惠寫入函式：供維護者更新目錄，公開金鑰無法直接寫入
create table if not exists public.admin_secrets (
  key text primary key,
  hash text not null
);
alter table public.admin_secrets enable row level security;
revoke all on table public.admin_secrets from anon, authenticated;
insert into public.admin_secrets (key, hash) values ('card_benefits_admin','faa0e696306aedf6cec9dbbc38055626e79b338db3a5b78ff104adc419a9a37c')
on conflict (key) do update set hash=excluded.hash;
create or replace function public.upsert_card_benefit(p_code text, p_bank text, p_name text, p_data jsonb)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if not exists (select 1 from public.admin_secrets
                 where key='card_benefits_admin'
                   and hash=encode(sha256(convert_to(p_code,'UTF8')),'hex')) then
    raise exception 'invalid admin code';
  end if;
  insert into public.card_benefits (bank,name,data,updated_at)
  values (p_bank,p_name,p_data,now())
  on conflict (bank,name) do update set data=excluded.data, updated_at=now();
end;
$$;
revoke all on function public.upsert_card_benefit(text,text,text,jsonb) from public;
grant execute on function public.upsert_card_benefit(text,text,text,jsonb) to anon, authenticated;
