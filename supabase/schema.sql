-- Estrutura inicial para futura persistência online do MONTÉRAN.
-- Execute no SQL Editor do Supabase somente depois de criar seu projeto.
create table if not exists public.products (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 category text not null,
 price numeric(10,2) not null default 0,
 description text,
 notes text,
 image_url text,
 featured boolean not null default false,
 active boolean not null default true,
 created_at timestamptz not null default now()
);
create table if not exists public.orders (
 id uuid primary key default gen_random_uuid(),
 order_code text unique not null,
 customer_name text not null,
 items jsonb not null default '[]'::jsonb,
 total numeric(10,2) not null default 0,
 status text not null default 'Recebido',
 created_at timestamptz not null default now()
);
alter table public.products enable row level security;
alter table public.orders enable row level security;
-- Políticas públicas de leitura apenas para produtos ativos.
create policy "Public can view active products" on public.products
 for select using (active = true);
-- Pedidos e alterações administrativas devem receber políticas restritas
-- após configurar autenticação de administrador. Não habilite escrita pública.
