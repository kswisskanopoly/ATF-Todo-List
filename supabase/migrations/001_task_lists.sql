-- ATF Team Warm-Up: custom task lists
-- Run this script once in the Supabase SQL Editor for the project.

create table if not exists public.task_lists (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(trim(name)) between 1 and 60),
  created_at timestamptz not null default now()
);

create index if not exists task_lists_user_id_idx
  on public.task_lists(user_id);

alter table public.task_lists enable row level security;

drop policy if exists "Users can view their own task lists" on public.task_lists;
create policy "Users can view their own task lists"
  on public.task_lists for select
  using (auth.uid() = user_id);

drop policy if exists "Users can create their own task lists" on public.task_lists;
create policy "Users can create their own task lists"
  on public.task_lists for insert
  with check (auth.uid() = user_id);

drop policy if exists "Users can rename their own task lists" on public.task_lists;
create policy "Users can rename their own task lists"
  on public.task_lists for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own task lists" on public.task_lists;
create policy "Users can delete their own task lists"
  on public.task_lists for delete
  using (auth.uid() = user_id);

alter table public.tasks
  add column if not exists list_id uuid
  references public.task_lists(id) on delete cascade;

-- Give every existing account one default list and preserve its existing tasks.
insert into public.task_lists (user_id, name)
select distinct t.user_id, 'My Tasks'
from public.tasks t
where t.user_id is not null
  and not exists (
    select 1 from public.task_lists l
    where l.user_id = t.user_id
  );

update public.tasks t
set list_id = (
  select l.id
  from public.task_lists l
  where l.user_id = t.user_id
  order by l.created_at asc
  limit 1
)
where t.list_id is null
  and t.user_id is not null;

create index if not exists tasks_user_list_created_idx
  on public.tasks(user_id, list_id, created_at desc);
