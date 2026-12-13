<div align="center">

# 🏡 Nosso Enxoval

**Lista de presentes simples, bonita e sem complicação.**
Escolheu um item? Deixa o nome, e ele some da lista pra ninguém repetir.

![HTML](https://img.shields.io/badge/HTML%2FCSS%2FJS-sem%20build-171717?style=flat-square)
![Supabase](https://img.shields.io/badge/banco-Supabase%20(gr%C3%A1tis)-3ecf8e?style=flat-square)
![Responsivo](https://img.shields.io/badge/mobile-first-171717?style=flat-square)
![Custo](https://img.shields.io/badge/custo-R%24%200-15803d?style=flat-square)

<br>

<img src="docs/demo.gif" alt="Demonstração: escolhendo um presente e reservando" width="820">

</div>

---

## ✨ O que ele faz

| | |
|---|---|
| 🎁 **Lista com fotos reais** | Cada item tem a foto do produto e links para comprar (Magalu, Mercado Livre, Shopee, Amazon). |
| 👋 **Boas-vindas** | Na primeira visita aparece uma historinha e a pessoa diz o nome antes de ver a lista. |
| 🔒 **Reserva em um clique** | Com o nome já informado, é só clicar em *Vou dar este presente*. |
| 🚫 **Sem repetição** | O item reservado fica cinza e mostra só *Já reservado*. O convidado nunca vê o nome de quem deu. O banco recusa dois nomes no mesmo item, mesmo se duas pessoas clicarem juntas. |
| 🔄 **Atualiza sozinho** | A lista se atualiza a cada 20 segundos e quando a pessoa volta pra aba. |
| 🗝️ **Painel do casal** | `admin.html` mostra quem deu o quê, quando, o que ainda falta, e baixa tudo em planilha. |
| 📱 **Funciona no celular** | Layout feito pensando em quem vai abrir pelo WhatsApp. |
| 💸 **Custo zero** | Site estático + Supabase no plano grátis. |

## 📸 Telas

<table>
<tr>
<td width="62%"><img src="docs/desktop.jpg" alt="Tela principal no computador"></td>
<td width="38%"><img src="docs/mobile.jpg" alt="Tela principal no celular"></td>
</tr>
<tr>
<td colspan="2"><img src="docs/welcome.jpg" alt="Tela de boas-vindas com a história e o nome"></td>
</tr>
<tr>
<td colspan="2"><img src="docs/modal.jpg" alt="Janela para reservar o presente"></td>
</tr>
<tr>
<td colspan="2"><img src="docs/admin.jpg" alt="Painel do casal: quem deu o quê (nomes de exemplo)"></td>
</tr>
</table>

## 🧱 Como é feito

```
enxovalgk/
├── index.html     # o site dos convidados (HTML + CSS + JS, sem build e sem dependências)
├── items.js       # a lista de itens do enxoval (é aqui que você edita)
├── admin.html     # painel do casal: quem deu o quê (protegido por código)
├── supabase.sql   # cria as tabelas, a privacidade e o acesso do casal
├── docs/          # imagens e GIF deste README
└── README.md
```

- **Front:** uma única página, sem framework. Abre em qualquer lugar.
- **Banco:** tabela `presentes (item_id UNIQUE, nome)` no Supabase, acessada pela API REST direto do navegador.
- **Segurança:** Row Level Security ligado. Visitantes só podem **inserir** e **ler o `item_id`** (a coluna do nome é bloqueada). Ninguém consegue editar ou apagar reserva pelo site.
- **Painel do casal:** uma função no banco (`admin_lista`) devolve os nomes só quando recebe o código certo. O código nunca fica no repositório, só o *hash* dele fica no banco.

## 🚀 Colocando no ar

### 1. Banco de dados (Supabase, grátis)

1. Crie um projeto em [supabase.com](https://supabase.com).
2. Escolha um **código de acesso** (longo, tipo uma senha) e gere o hash dele no terminal:

   ```bash
   printf 'SEU-CODIGO-AQUI' | shasum -a 256
   ```

3. Abra [`supabase.sql`](supabase.sql), troque `SEU_HASH_AQUI` pelo hash gerado, cole tudo no **SQL Editor → New query** e clique em **Run**.
4. Em **Project Settings → API Keys**, copie a **Project URL** e a **Publishable key** (`sb_publishable_…`).
5. Preencha no topo do `<script>` do [`index.html`](index.html) (e as duas constantes no topo do [`admin.html`](admin.html)):

```js
const CONFIG = {
  TITULO: "Nosso enxoval",
  SUBTITULO: "Estamos montando nossa casa…",
  SUPABASE_URL: "https://SEU-PROJETO.supabase.co",
  SUPABASE_ANON_KEY: "sb_publishable_..."
};
```

> A *publishable key* foi feita pra ficar no navegador. Quem protege os dados é o RLS do passo 2.
> **Nunca** coloque a *secret key* no site.

Sem a configuração, o site roda em **modo demonstração** (os nomes ficam só no aparelho de quem testa).

### 2. Publicar (GitHub Pages)

1. Em **Settings → Pages**, escolha **Deploy from a branch → `main` → `/ (root)`**.
2. Em cerca de 1 minuto o site fica em `https://SEU-USUARIO.github.io/enxovalgk/`.

> ⚠️ No plano grátis do GitHub, **Pages só funciona com repositório público**. Se o repositório for privado, desligue o Pages (ou use Netlify/Cloudflare Pages, que aceitam repositório privado de graça).

### 3. Testar local

```bash
open index.html
```

É só isso. Não precisa instalar nada.

## 🗝️ Painel do casal

Abra `admin.html` (no site publicado fica em `…/admin.html`), digite o código e pronto: lista de quem deu cada presente, horário, o que ainda falta e botão de planilha CSV.

A página tem `noindex` e só mostra algo com o código certo. **Guarde o código só com vocês.** Para trocar, gere outro hash e rode no SQL Editor:

```sql
update public.admin_config set code_hash = 'NOVO_HASH' where id = 1;
```

## 🛠️ Mexendo na lista

Os itens ficam no array `ITENS`, no arquivo [`items.js`](items.js):

```js
{
  "id": "airfryer",                    // identificador único (nunca repita, nunca troque depois que tiver reservas)
  "nome": "Air Fryer Mondial Forno Oven 12L",
  "cat": "Cozinha",                    // categoria do filtro
  "note": "Modelo AFON-12L-BI",        // texto pequeno (opcional)
  "img": "caminho-da-foto-no-cdn.jpg", // foto do produto
  "magalu": "https://www.magazineluiza.com.br/...",
  "q": "air fryer mondial afon-12l-bi" // termo usado nos links de busca das outras lojas
}
```

Quer **links seus** (mais de uma opção por item)? Use `opcoes`, que substitui os links automáticos:

```js
"opcoes": [
  { "loja": "Amazon",  "url": "https://..." },
  { "loja": "Shopee",  "url": "https://..." }
]
```

Para **tirar** um item da lista, apague a linha dele.

## 🧰 Dia a dia

| Quero… | Faço assim |
|---|---|
| Ver quem deu o quê | `admin.html` com o código (ou Supabase → **Table Editor → `presentes`**) |
| Desfazer uma reserva | Na mesma tabela, apague a linha do item |
| Zerar tudo | SQL Editor → `delete from public.presentes;` |

## 🌿 Fluxo de trabalho (Git)

- `main` é a versão publicada. Nada é commitado direto nela.
- Cada mudança nasce numa branch (`feat/…`, `fix/…`, `docs/…`), vai por **Pull Request** e entra na `main` com merge.
- Commits curtos, no imperativo, explicando o porquê.

## 📝 Notas

- As fotos vêm do CDN da Magalu. Se alguma deixar de carregar, o site mostra um 🎁 no lugar, sem quebrar.
- Preços não aparecem de propósito: mudam toda hora e ficariam errados.

<div align="center">

Feito com carinho para montar uma casa nova 🤍

</div>
