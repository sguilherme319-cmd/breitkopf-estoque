# Sistema de Estoque & Faturamento — versão site (Vercel)

Tudo pronto. Quando você voltar, a gente faz esses passos juntos (eu te guio clique a clique).
São ~15 minutos e você só precisa criar 1 conta e copiar/colar 2 coisas.

## O que tem nesta pasta
- `index.html` — o sistema (mesma cara do Claude: estoque, chaves, pendentes, faturamento, termo).
- `config.js` — onde você cola o endereço e a chave do banco.
- `1-schema.sql` — cria as tabelas do banco (roda 1 vez).
- `2-dados.sql` — coloca os 95 caminhões + 50 faturamentos + os 2 logins.

## Passo a passo
1. **Criar o banco (grátis):** entre em supabase.com, crie uma conta e um projeto novo.
2. **Montar as tabelas:** no projeto, menu **SQL Editor** → New query → cole TODO o `1-schema.sql` → **Run**.
3. **Colocar os dados:** mesma tela, nova query → cole TODO o `2-dados.sql` → **Run**.
4. **Pegar as 2 chaves:** menu **Project Settings → API**. Copie:
   - **Project URL** → cole no `config.js` em `SUPABASE_URL`.
   - Chave **anon public** → cole no `config.js` em `SUPABASE_KEY`.
5. **Publicar na Vercel:** suba esta pasta no GitHub e, na Vercel, **New Project → importar o repositório → Deploy**.
   (Ou arraste a pasta direto na Vercel.)
6. **Pronto!** Abre no link da Vercel. Login:
   - `Andre.breitkopf` / `Breitkopf@2026`
   - `Guilherme.Breitkopf` / `Breitkopf@2026`

## Importante (segurança)
É uma ferramenta interna. **Não divulgue o link por aí** — quem tiver o link e a senha entra.
Depois dá pra reforçar o login (cada pessoa com e-mail e senha de verdade). A gente faz isso se você quiser.

> Qualquer dúvida nesses passos, é só me chamar aqui que eu faço junto com você.
