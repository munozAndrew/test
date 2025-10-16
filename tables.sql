create table profiles (
  id bigint generated always as identity primary key,
  user_id uuid not null, -- connect with User table if implemented
  event_count int default 1,
  event_type text not null check (event_type in ('purchase', 'post', 'like', 'comment')),
  category text not null check (category in ('auth', 'engagement', 'content')),
  created_at timestamp with time zone default now()
)
