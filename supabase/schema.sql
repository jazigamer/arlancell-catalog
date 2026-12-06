-- Rode este arquivo inteiro no Supabase: SQL Editor > New query > Run
create table if not exists public.catalogo (
  id int primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.catalogo enable row level security;

drop policy if exists "leitura publica" on public.catalogo;
create policy "leitura publica" on public.catalogo for select using (true);
drop policy if exists "lojista insere" on public.catalogo;
create policy "lojista insere" on public.catalogo for insert to authenticated with check (true);
drop policy if exists "lojista atualiza" on public.catalogo;
create policy "lojista atualiza" on public.catalogo for update to authenticated using (true) with check (true);

insert into public.catalogo (id, data) values (1, '{"cfg": {"nome": "Arlancell", "whats": "", "endereco": "Av. Tiradentes, 745 - Aracoaiba", "insta": "arlancell", "aviso": "🎄 Ofertas de Natal e Ano Novo · Aparelhos com garantia · Parcelamos em até 21x 🎆"}, "itens": []}'::jsonb) on conflict (id) do nothing;

-- Bucket publico para fotos e videos
insert into storage.buckets (id, name, public) values ('fotos', 'fotos', true) on conflict (id) do nothing;
drop policy if exists "fotos leitura" on storage.objects;
create policy "fotos leitura" on storage.objects for select using (bucket_id = 'fotos');
drop policy if exists "fotos envio lojista" on storage.objects;
create policy "fotos envio lojista" on storage.objects for insert to authenticated with check (bucket_id = 'fotos');
drop policy if exists "fotos troca lojista" on storage.objects;
create policy "fotos troca lojista" on storage.objects for update to authenticated using (bucket_id = 'fotos');
drop policy if exists "fotos exclui lojista" on storage.objects;
create policy "fotos exclui lojista" on storage.objects for delete to authenticated using (bucket_id = 'fotos');
