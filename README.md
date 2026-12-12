# amandalima.dev

Portfólio pessoal estático, feito com HTML, CSS e JavaScript puro.
Sem build, sem dependências de produção e pronto para o GitHub Pages.

- **Site:** [amandalima.dev](https://amandalima.dev)
- **Repositório:** [github.com/aolivma/amandalimadev](https://github.com/aolivma/amandalimadev)

## Rodar localmente

Como o site usa apenas arquivos estáticos, qualquer servidor local funciona:

```bash
python3 -m http.server 8000
```

Depois abra <http://localhost:8000>.

> Abrir o `index.html` direto no navegador também funciona, mas um servidor local
> reproduz melhor o comportamento de produção.

## Estrutura

```text
.
├── index.html                  # Conteúdo principal do portfólio
├── 404.html                    # Página de erro personalizada
├── projetos/
│   └── bolso/
│       └── index.html          # Estudo de caso do Bolso
├── assets/
│   ├── css/
│   │   ├── styles.css          # Tema, layout e responsividade
│   │   └── projeto.css         # Estilos das páginas de projeto
│   ├── js/main.js              # Menu mobile, scrollspy, animações e cópia
│   └── img/
│       ├── favicon.svg
│       ├── og-image.png        # Imagem de compartilhamento (1200×630)
│       ├── og-image.svg        # Fonte editável da imagem acima
│       ├── bolso-*.svg         # Mockups do estudo de caso do Bolso
│       ├── bolso-og.png        # Compartilhamento do projeto Bolso
│       └── project-*.svg       # Capas dos demais projetos
├── CNAME                       # Domínio personalizado do GitHub Pages
├── .nojekyll                   # Desativa o processamento do Jekyll
├── robots.txt
├── sitemap.xml
└── LICENSE
```

## Personalizar

### Textos e seções

Todo o conteúdo fica em `index.html`:

- **Hero:** título, descrição, status de disponibilidade e localização.
- **Sobre:** bio e painel "Agora".
- **Projetos:** três cards com título, descrição, tags e link.
- **Contato:** e-mail e redes sociais.
- **SEO:** `<title>`, meta description, Open Graph e JSON-LD no `<head>`.

### Dados que precisam ser trocados

Este template vem com dados de exemplo. Antes de publicar, revise:

- [ ] `amanda@amandalima.dev` — e-mail de contato.
- [ ] `https://www.linkedin.com/in/amandaollima/` — link do seu perfil.
- [ ] `https://github.com/aolivma` — já aponta para o seu GitHub.
- [ ] Nomes, descrições e links dos projetos (todos apontam para o seu perfil).
- [ ] Textos da seção "Sobre" e do painel "Agora".
- [ ] Status "Não disponível para novos projetos", conforme sua disponibilidade.
- [ ] `og-image.svg` / `og-image.png` e `favicon.svg` quando quiser usar sua marca.

### Cores e tipografia

Os tokens de design ficam no topo de `assets/css/styles.css`, em `:root`:

```css
--bg: #08080a;
--surface: #101014;
--text: #f4f4f5;
--muted: #a1a1aa;
--accent: #8b5cf6;
```

As fontes são **Inter** e **JetBrains Mono**, carregadas pelo Google Fonts.
Para funcionar 100% offline, baixe os arquivos e sirva-os localmente.

### Projetos

Cada card está em `<article class="project-card">`. Para adicionar um quarto
projeto, copie um card e ajuste os dados. A grade se reorganiza sozinha.

As capas são SVGs em `assets/img/`. Substitua por screenshots reais (PNG/WebP)
quando tiver os projetos prontos, mantendo a proporção de `16:10`.

### Páginas de projeto

O estudo de caso do Bolso fica em `projetos/bolso/index.html` e usa
`assets/css/projeto.css` além do CSS principal. As imagens ficam em
`assets/img/bolso-*.svg` e a imagem de compartilhamento em `bolso-og.png`,
gerada a partir de `bolso-og.svg`.

Para criar outra página de projeto, copie a pasta `projetos/bolso/`, ajuste o
conteúdo, os links, o JSON-LD e as imagens. A estrutura de classes `.case-*`
já cobre hero, números, galeria, passos, diferenciais, tecnologia e instalação.
Não esqueça de adicionar a nova URL ao `sitemap.xml` e de linká-la no card
correspondente em `index.html`.

### Imagem de compartilhamento

`assets/img/og-image.png` é usada nas prévias de link. A versão editável está em
`assets/img/og-image.svg`. Para regerar o PNG com Chrome:

```bash
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless=new --hide-scrollbars \
  --window-size=1200,630 \
  --screenshot=assets/img/og-image.png \
  "file://$PWD/assets/img/og-image.svg"
```

## Publicar no GitHub Pages

1. Envie as alterações para a branch `main`:

   ```bash
   git add .
   git commit -m "Cria portfólio"
   git push origin main
   ```

2. No GitHub, abra **Settings → Pages**.
3. Em **Build and deployment**, selecione:
   - **Source:** `Deploy from a branch`
   - **Branch:** `main`
   - **Folder:** `/ (root)`
4. Clique em **Save**. O site ficará disponível em
   `https://aolivma.github.io/amandalimadev/` até o domínio propagar.
5. Em **Custom domain**, informe `amandalima.dev` e salve. O arquivo `CNAME`
   já contém esse valor.

### Configurar o DNS

No painel do seu registrador (ou Cloudflare), crie estes registros:

| Tipo  | Nome | Valor                    |
| ----- | ---- | ------------------------ |
| A     | `@`  | `185.199.108.153`        |
| A     | `@`  | `185.199.109.153`        |
| A     | `@`  | `185.199.110.153`        |
| A     | `@`  | `185.199.111.153`        |
| CNAME | `www`| `aolivma.github.io`      |

- Se o domínio já apontava para outro serviço (Google Sites, Squarespace etc.),
  **remova os registros antigos** de `A`/`CNAME` e desative qualquer
  encaminhamento/forwarding antes de adicionar os registros do GitHub. Neste
  domínio, o apex usa um `A` do Squarespace e o `www` aponta para
  `ghs.googlehosted.com` (Google Sites).
- **Não apague registros de e-mail** (`MX`, `SPF`, `DKIM`). Este domínio usa
  Mailgun para e-mail; esses registros devem continuar intactos.
- Se estiver usando Cloudflare, deixe o proxy **desligado** (nuvem cinza)
  durante a configuração inicial.
- A propagação do DNS pode levar de alguns minutos a 24 horas. O domínio atual
  usa TTL de 4 horas, então o cache pode demorar até esse tempo para expirar.
- Depois que o domínio estiver funcionando, volte em **Settings → Pages** e
  marque **Enforce HTTPS**.

O GitHub redireciona automaticamente `www.amandalima.dev` para
`https://amandalima.dev` depois que o certificado é emitido.

## Acessibilidade e performance

- HTML semântico, link de pular conteúdo e foco visível.
- Navegação por teclado no menu mobile, com fechamento por `Esc`.
- Animações desativadas para quem prefere movimento reduzido.
- Imagens com `loading="lazy"` e textos alternativos.
- Sem frameworks, sem JavaScript bloqueante e sem build.

## Licença

Distribuído sob a licença **AGPL-3.0**. Veja [LICENSE](LICENSE).
