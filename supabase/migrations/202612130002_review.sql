-- Apply after the initial atlas migration. Editor assignment is administrator-only.
create table public.atlas_editors(user_id uuid primary key references auth.users(id) on delete cascade);
alter table public.atlas_editors enable row level security;
revoke all on public.atlas_editors from anon,authenticated;
create function public.atlas_is_editor() returns boolean language sql stable security definer set search_path='' as $$ select exists(select 1 from public.atlas_editors where user_id=auth.uid()) $$;
revoke all on function public.atlas_is_editor() from public;
grant execute on function public.atlas_is_editor() to authenticated;
create table public.atlas_submissions(
 id uuid primary key default gen_random_uuid(),
 author_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 payload jsonb not null check(jsonb_typeof(payload)='object'),
 status text not null default 'pending' check(status in ('pending','approved','rejected')),
 submitted_at timestamptz not null default now(),
 review_note text not null default '',
 reviewed_at timestamptz,
 reviewer_id uuid references auth.users(id)
);
alter table public.atlas_submissions enable row level security;
revoke all on public.atlas_submissions from anon,authenticated;
grant select on public.atlas_submissions to anon,authenticated;
grant insert(payload) on public.atlas_submissions to authenticated;
create policy public_approved on public.atlas_submissions for select to anon,authenticated using(status='approved');
create policy own_submissions on public.atlas_submissions for select to authenticated using(author_id=auth.uid() or public.atlas_is_editor());
create policy submit_own on public.atlas_submissions for insert to authenticated with check(author_id=auth.uid() and status='pending');
-- Expose only public fields, not author identifiers, through a dedicated RPC.
revoke select on public.atlas_submissions from anon,authenticated;
create function public.atlas_catalog() returns table(id uuid,payload jsonb) language sql stable security definer set search_path='' as $$ select s.id,s.payload from public.atlas_submissions s where s.status='approved' order by s.submitted_at desc limit 500 $$;
revoke all on function public.atlas_catalog() from public;
grant execute on function public.atlas_catalog() to anon,authenticated;
create function public.atlas_queue() returns table(id uuid,payload jsonb,status text,review_note text) language sql stable security definer set search_path='' as $$ select s.id,s.payload,s.status,s.review_note from public.atlas_submissions s where s.author_id=auth.uid() or public.atlas_is_editor() order by s.submitted_at desc limit 500 $$;
revoke all on function public.atlas_queue() from public;
grant execute on function public.atlas_queue() to authenticated;
create function public.atlas_review(target uuid,decision text,note text) returns void language plpgsql security definer set search_path='' as $$ begin
 if not public.atlas_is_editor() then raise exception 'Editor required'; end if;
 if decision not in ('approved','rejected') or note is null or length(trim(note))=0 then raise exception 'Decision and evidence note required'; end if;
 update public.atlas_submissions set status=decision,review_note=note,reviewed_at=now(),reviewer_id=auth.uid() where id=target and status='pending';
 if not found then raise exception 'Pending submission not found'; end if;
end $$;
revoke all on function public.atlas_review(uuid,text,text) from public;
grant execute on function public.atlas_review(uuid,text,text) to authenticated;
