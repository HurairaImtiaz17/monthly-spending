create table if not exists public.expenses (
  id text primary key,
  user_id uuid not null references auth.users (id) on delete cascade,
  expense_date date not null,
  amount numeric(12, 2) not null check (amount > 0),
  category text not null,
  note text not null default '',
  created_at timestamptz not null default now()
);

create index if not exists expenses_user_date_idx
  on public.expenses (user_id, expense_date desc);

alter table public.expenses enable row level security;

drop policy if exists "Users manage their own expenses" on public.expenses;
create policy "Users manage their own expenses"
  on public.expenses
  for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update, delete on public.expenses to authenticated;

create table if not exists public.spending_settings (
  user_id uuid primary key references auth.users (id) on delete cascade,
  rate numeric(14, 8) check (rate is null or rate > 0),
  rate_source text,
  rate_updated_at timestamptz,
  rate_date text
);

alter table public.spending_settings enable row level security;

drop policy if exists "Users manage their own spending settings" on public.spending_settings;
create policy "Users manage their own spending settings"
  on public.spending_settings
  for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update, delete on public.spending_settings to authenticated;