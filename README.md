# Arlancell · Catálogo (Natal + Ano Novo)

Site estático (HTML) com painel do lojista. Banco, login e fotos ficam no Supabase; hospedagem na Vercel; código no GitHub.

## 1. Supabase (banco + login + fotos)
1. Crie um projeto em supabase.com.
2. **SQL Editor > New query**: cole o conteúdo de `supabase/schema.sql` e clique em **Run**.
3. **Authentication > Users > Add user > Create new user**, com **Auto Confirm User** marcado:
   - `arlan@arlancell.app` + a senha escolhida
   - `jazitech@arlancell.app` + a senha escolhida
   (no login do site basta digitar `Arlan` ou `jazitech`).
4. **Authentication > Sign In / Providers**: desative **Allow new users to sign up**. Sem isso, qualquer pessoa poderia criar conta e editar preços.
5. **Project Settings > API**: copie a **Project URL** e a chave **anon public**.
6. Cole os dois valores em `config.js`.

## 2. GitHub
```bash
git init
git add .
git commit -m "Catálogo Arlancell"
git branch -M main
git remote add origin https://github.com/SEU-USUARIO/arlancell-catalogo.git
git push -u origin main
```

## 3. Vercel
1. vercel.com > **Add New > Project** > importe o repositório.
2. Framework Preset: **Other**. Não precisa de build nem de variáveis.
3. **Deploy**. Cada `git push` publica de novo sozinho.

## Uso
- Rodapé do site > **Acesso lojista** > entre, cadastre os aparelhos e clique em **Publicar alterações**.
- Fotos e vídeos vão para o Supabase Storage (vídeo até 20 MB).
- Para voltar ao tema normal depois do Ano Novo, é só trocar a faixa de aviso em **Dados da loja** e pedir a troca de visual.
