-- ATF Team Warm-Up: current custom-list schema
-- The application uses public.lists (not public.task_lists).
-- Review the schema and back up the database before applying.

create table if not exists public.lists (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(trim(name)) between 1 and 60),
  created_at timestamptz not null default now()
);

create index if not exists lists_user_id_created_at_idx
  on public.lists(user_id, created_at);

alter table public.lists enable row level security;

drop policy if exists "Users manage own lists" on public.lists;
create policy "Users manage own lists"
  on public.lists
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

alter table public.tasks
  add column if not exists list_id uuid;

do $$
begin
  if not exists (
    select 1
    from pg_constraint
    where conname = 'tasks_list_id_fkey'
      and conrelid = 'public.tasks'::regclass
  ) then
    alter table public.tasks
      add constraint tasks_list_id_fkey
      foreign key (list_id) references public.lists(id) on delete cascade;
  end if;
end
$$;

-- Create a default list for each account that already has tasks but no list.
insert into public.lists (user_id, name)
select distinct t.user_id, 'My Tasks'
from public.tasks t
where t.user_id is not null
  and not exists (
    select 1
    from public.lists l
    where l.user_id = t.user_id
  );

-- Preserve existing tasks by assigning any unlinked task to its owner's first list.
update public.tasks t
set list_id = (
  select l.id
  from public.lists l
  where l.user_id = t.user_id
  order by l.created_at asc, l.id
  limit 1
)
where t.list_id is null
  and t.user_id is not null;

create index if not exists tasks_user_list_created_idx
  on public.tasks(user_id, list_id, created_at desc);
