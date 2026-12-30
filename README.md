RICARDO GARAGE: colocar no ar com domínio próprio

1. Crie um projeto em supabase.com.
2. Abra supabase.sql, troque EMAIL_DO_RICARDO pelo e-mail dele e rode no SQL Editor.
3. Em Authentication > Users, crie o usuário do Ricardo com o mesmo e-mail e uma senha.
4. Em index.html, procure "const SUPABASE" e preencha url e key
   (Project Settings > API: Project URL e chave pública "anon"/"publishable". Nunca use a chave "service_role").
5. Suba a pasta inteira na hospedagem (Vercel, Netlify, Hostinger...).

O Ricardo entra em seudominio.com.br/#dono com e-mail e senha.
