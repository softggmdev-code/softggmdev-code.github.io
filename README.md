# Studio GGM — site institucional

Site oficial da **Studio GGM** (desenvolvimento de aplicativos e soluções digitais), preparado para o
GitHub Pages em https://softggmdev-code.github.io/ (repositório `softggmdev-code.github.io`, branch `main`,
publicação pela raiz, HTTPS).

Site estático, em português, sem scripts, sem cookies, sem fontes externas e sem rastreamento.
A política de segurança de conteúdo (CSP) de cada página bloqueia scripts e recursos de terceiros.

## Páginas
| Arquivo | Conteúdo |
|---|---|
| `index.html` | Apresentação da Studio GGM |
| `sobre.html` | Missão, processo e tecnologia |
| `aplicativos.html` | Portfólio: 9 Meses — Minha Gravidez e Maná — Bíblia e Orações |
| `automacao.html` | Ferramenta interna Studio GGM Automação (página para o OAuth do Google) |
| `privacidade.html` | Política de privacidade do site e da ferramenta (rascunho em revisão) |
| `termos.html` | Termos de uso (rascunho em revisão) |
| `suporte.html` | Contato, suporte e dúvidas frequentes |
| `marca.html` | Manual básico da identidade visual |
| `404.html` | Página de erro do GitHub Pages |
| `app-ads.txt` | Vendedores autorizados do AdMob (raiz do domínio do desenvolvedor) |

## Como editar
As páginas da raiz são **geradas**. Edite `fonte/paginas/*.html` (conteúdo) ou `fonte/_layout.html`
(cabeçalho, rodapé e metadados) e rode, na raiz do repositório:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ferramentas\build.ps1
```

- `ferramentas/gerar-imagens.ps1` recria favicon, ícones e a imagem de compartilhamento a partir do símbolo.
- `ferramentas/servidor-local.ps1` serve o site em http://localhost:8765/ para testes.
- A versão exibida no rodapé vem do arquivo `VERSION`. Registre mudanças no `CHANGELOG.md`.

## Google Search Console
Para verificar a propriedade de `https://softggmdev-code.github.io/`, coloque na raiz o arquivo
`google<código>.html` fornecido pelo Search Console, sem alterar o conteúdo, e publique.

## Segurança
Este repositório é público. Nunca adicione credenciais, tokens, arquivos `client_secret`,
relatórios internos ou conteúdo de repositórios privados. A pasta `_privado/` é ignorada pelo Git.

© 2026 Studio GGM.
