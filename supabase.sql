-- 1) Troque o e-mail abaixo pelo e-mail do Ricardo (4 lugares) e rode no SQL Editor do Supabase.
-- 2) Crie o usuário dele em Authentication > Users > Add user (com senha).
create table public.veiculos (id text primary key, dados jsonb not null, criado_em timestamptz default now());
alter table public.veiculos enable row level security;
create policy "todos veem" on public.veiculos for select using (true);
create policy "dono edita" on public.veiculos for all to authenticated
  using (auth.jwt()->>'email' = 'EMAIL_DO_RICARDO') with check (auth.jwt()->>'email' = 'EMAIL_DO_RICARDO');
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types) values ('fotos','fotos',true,5242880,array['image/jpeg']);
create policy "dono fotos" on storage.objects for all to authenticated
  using (bucket_id='fotos' and auth.jwt()->>'email' = 'EMAIL_DO_RICARDO') with check (bucket_id='fotos' and auth.jwt()->>'email' = 'EMAIL_DO_RICARDO');

-- Veículos iniciais, tirados do Instagram
insert into public.veiculos (id, dados) values
('corsa-sedan','{"tipo": "carro", "marca": "Chevrolet", "modelo": "Corsa Sedan", "ano": "", "cor": "Prata", "km": 0, "preco": 0, "cambio": "", "combustivel": "", "descricao": "", "opcionais": [], "fotos": ["img/corsa.jpg"], "status": "venda", "destino": "", "criado": 1766000000000}'::jsonb),
('gol-g4','{"tipo": "carro", "marca": "Volkswagen", "modelo": "Gol 2 portas", "ano": "", "cor": "Branco", "km": 0, "preco": 0, "cambio": "", "combustivel": "", "descricao": "", "opcionais": [], "fotos": ["img/gol4.jpg"], "status": "venda", "destino": "", "criado": 1765913600000}'::jsonb),
('gol-g5','{"tipo": "carro", "marca": "Volkswagen", "modelo": "Gol 4 portas", "ano": "", "cor": "Branco", "km": 0, "preco": 0, "cambio": "", "combustivel": "", "descricao": "", "opcionais": [], "fotos": ["img/gol5.jpg"], "status": "venda", "destino": "", "criado": 1765827200000}'::jsonb),
('parati','{"tipo": "carro", "marca": "Volkswagen", "modelo": "Parati", "ano": "", "cor": "Branca", "km": 0, "preco": 0, "cambio": "", "combustivel": "", "descricao": "", "opcionais": [], "fotos": ["img/parati.jpg"], "status": "venda", "destino": "", "criado": 1765740800000}'::jsonb),
('v-corsa','{"tipo": "carro", "marca": "Chevrolet", "modelo": "Corsa", "ano": "", "cor": "Vermelho", "km": 0, "preco": 0, "cambio": "", "combustivel": "", "descricao": "", "opcionais": [], "fotos": ["img/v0.jpg"], "status": "vendido", "destino": "Pato Branco, PR", "criado": 1765654400000}'::jsonb),
('v-celta-preto','{"tipo": "carro", "marca": "Chevrolet", "modelo": "Celta", "ano": "2012", "cor": "Preto", "km": 0, "preco": 0, "cambio": "", "combustivel": "", "descricao": "", "opcionais": [], "fotos": ["img/celta.jpg"], "status": "vendido", "destino": "Xanxerê, SC", "criado": 1765568000000}'::jsonb),
('v-celta-prata','{"tipo": "carro", "marca": "Chevrolet", "modelo": "Celta", "ano": "2012", "cor": "Prata", "km": 0, "preco": 0, "cambio": "", "combustivel": "", "descricao": "", "opcionais": [], "fotos": ["img/v2.jpg"], "status": "vendido", "destino": "", "criado": 1765481600000}'::jsonb),
('v-golf','{"tipo": "carro", "marca": "Volkswagen", "modelo": "Golf Flash", "ano": "", "cor": "Preto", "km": 0, "preco": 0, "cambio": "", "combustivel": "", "descricao": "", "opcionais": [], "fotos": ["img/v3.jpg"], "status": "vendido", "destino": "", "criado": 1765395200000}'::jsonb),
('v-celta-04','{"tipo": "carro", "marca": "Chevrolet", "modelo": "Celta", "ano": "2004", "cor": "Prata", "km": 0, "preco": 0, "cambio": "", "combustivel": "", "descricao": "", "opcionais": [], "fotos": ["img/v4.jpg"], "status": "vendido", "destino": "", "criado": 1765308800000}'::jsonb);
