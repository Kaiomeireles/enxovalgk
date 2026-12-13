# Lista de Enxoval

## 1. Criar o banco grátis (2 minutos)
1. Entre em https://supabase.com e crie uma conta grátis → **New project**.
2. Vá em **SQL Editor → New query**, cole o conteúdo de `supabase.sql` e clique **Run**.
3. Vá em **Project Settings → API** e copie a **Project URL** e a chave **anon public**.
4. Abra `index.html`, e preencha no topo do script:
   ```js
   SUPABASE_URL: "https://xxxx.supabase.co",
   SUPABASE_ANON_KEY: "sua-chave-anon"
   ```
   (a chave anon é pública por design; a segurança vem das regras do `supabase.sql`)

## 2. Colocar seus links
No `index.html`, em cada item adicione `opcoes`:
```js
{id:"airfryer", nome:"Airfryer", cat:"Cozinha", ico:"🍟",
 opcoes:[{loja:"Amazon", url:"https://..."},{loja:"Shopee", url:"https://..."}]}
```
Sem `opcoes`, o site cria links de busca automaticamente.

## 3. Publicar grátis
Arraste a pasta em https://app.netlify.com/drop (ou use GitHub Pages / Vercel).

## Desfazer uma reserva
Supabase → Table Editor → `presentes` → apague a linha.
