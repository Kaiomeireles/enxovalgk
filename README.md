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
| 🔒 **Reserva por nome** | O convidado clica em *Vou dar este presente*, escreve o nome e pronto. |
| 🚫 **Sem repetição** | O item reservado fica cinza e mostra *Presente de Fulano*. O banco recusa dois nomes no mesmo item, mesmo se duas pessoas clicarem juntas. |
| 🔄 **Atualiza sozinho** | A lista se atualiza a cada 20 segundos e quando a pessoa volta pra aba. |
| 📱 **Funciona no celular** | Layout feito pensando em quem vai abrir pelo WhatsApp. |
| 💸 **Custo zero** | Site estático + Supabase no plano grátis. |

## 📸 Telas

<table>
<tr>
<td width="62%"><img src="docs/desktop.jpg" alt="Tela principal no computador"></td>
<td width="38%"><img src="docs/mobile.jpg" alt="Tela principal no celular"></td>
</tr>
<tr>
<td colspan="2"><img src="docs/modal.jpg" alt="Janela para reservar o presente"></td>
</tr>
</table>

## 🧱 Como é feito

```
enxovalgk/
├── index.html     # o site inteiro (HTML + CSS + JS, sem build e sem dependências)
├── supabase.sql   # cria a tabela e as regras de segurança do banco
├── docs/          # imagens e GIF deste README
└── README.md
```

- **Front:** uma única página, sem framework. Abre em qualquer lugar.
- **Banco:** tabela `presentes (item_id UNIQUE, nome)` no Supabase, acessada pela API REST direto do navegador.
- **Segurança:** Row Level Security ligado. Visitantes só podem **ler** e **inserir**. Ninguém consegue editar ou apagar reserva pelo site.

## 🚀 Colocando no ar

### 1. Banco de dados (Supabase, grátis)

1. Crie um projeto em [supabase.com](https://supabase.com).
2. Abra **SQL Editor → New query**, cole o conteúdo de [`supabase.sql`](supabase.sql) e clique em **Run**.
3. Em **Project Settings → API Keys**, copie a **Project URL** e a **Publishable key** (`sb_publishable_…`).
4. No topo do `<script>` do [`index.html`](index.html), preencha:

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

## 🛠️ Mexendo na lista

Os itens ficam no array `ITENS`, dentro do `index.html`:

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
| Ver quem deu o quê | Supabase → **Table Editor → `presentes`** |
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
