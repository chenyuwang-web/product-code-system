-- 編碼原則的雲端設定表：存放自訂物料類型與內建類型名稱覆寫，讓所有電腦共用。
-- 在 Supabase 後台 → SQL Editor 貼上執行一次即可。
create table if not exists public.app_settings (
    key        text primary key,
    value      jsonb not null,
    updated_at timestamptz not null default now()
);

-- 網站目前用 publishable（anon）金鑰直接讀寫，權限比照其他資料表開放讀取與新增／更新
alter table public.app_settings enable row level security;

drop policy if exists "app_settings read"   on public.app_settings;
drop policy if exists "app_settings insert" on public.app_settings;
drop policy if exists "app_settings update" on public.app_settings;

create policy "app_settings read"   on public.app_settings for select to anon, authenticated using (true);
create policy "app_settings insert" on public.app_settings for insert to anon, authenticated with check (true);
create policy "app_settings update" on public.app_settings for update to anon, authenticated using (true) with check (true);
