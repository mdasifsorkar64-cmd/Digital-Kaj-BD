-- Run this ONCE in Supabase SQL Editor only after the owner's account is registered.
-- Replace the placeholder with the email used for the owner's account.
-- Do not publish the real email in this repository.
insert into public.user_roles (user_id, role)
select id, 'admin'
from auth.users
where lower(email) = lower('YOUR_OWNER_EMAIL_HERE')
on conflict (user_id) do update set role = 'admin';

-- Verification: this should return exactly one row for the owner account.
select u.email, r.role
from auth.users u
join public.user_roles r on r.user_id = u.id
where lower(u.email) = lower('YOUR_OWNER_EMAIL_HERE');
