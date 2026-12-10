# Identidade visual — Studio GGM

Versão 1.0 (2026-12-10). Página pública: `marca.html`.

## Conceito
Um **G** desenhado por um único traço contínuo (o cuidado artesanal) com um **pixel** na cor Brasa no
centro (o digital). O pixel é reutilizado como elemento gráfico: marcadores, sublinhados e ponto final do logotipo.

## Arquivos (`assets/marca/`)
| Arquivo | Uso |
|---|---|
| `simbolo.svg` | Símbolo principal (favicon SVG, avatar, ícone) |
| `simbolo-mono.svg` | Uma cor, sobre Tinta |
| `logo-claro.svg` / `logo-escuro.svg` | Logotipo horizontal para fundo claro / escuro |
| `icone-512.png`, `apple-touch-icon.png` | Ícones raster |
| `og-image.png` | Compartilhamento (1200×630) |
| `../../favicon.ico` | Favicon 16/32/48 |

O "GGM" do logotipo é desenhado em traços (não depende de fonte). A palavra "STUDIO" usa Segoe UI/Inter/Helvetica;
para impressão profissional, converter esse texto em curvas num editor vetorial.

## Cores
| Nome | Hex | Uso |
|---|---|---|
| Tinta | `#0D1024` | Fundos escuros, títulos |
| Índigo | `#5B4BFF` | Cor da marca, botões |
| Índigo escuro | `#3A2DD8` | Links sobre branco (contraste AA) |
| Índigo fundo | `#2A1F9E` | Fim do degradê do símbolo |
| Brasa | `#FF6B4A` | Acento; pouca área; nunca em texto pequeno |
| Névoa | `#F4F5FB` | Fundos alternados |
| Grafite | `#4A5068` | Texto secundário |
| Texto | `#1B1F33` | Texto corrido |

## Tipografia
Fontes do sistema: Segoe UI Variable (Windows), San Francisco (Apple), Roboto (Android).
Títulos 650–700 com espaçamento −0,02 a −0,035 em; texto 400, 17 px, entrelinha 1,65; rótulos em caixa alta com espaçamento 0,16 em.

## Elementos reutilizáveis (style.css)
Herói escuro com grade, rótulo com pixel (`.eyebrow`), cartões (`.card`), lista de verificação (`.check`, `.check.nao`),
passos numerados (`.steps`), destaques com barra Brasa (`.stat`), chamada (`.cta`), aviso (`.notice`), sumário de documento (`.toc`).

## Regras
Área livre mínima: metade da altura do símbolo. Altura mínima do logotipo: 24 px.
Não distorcer, girar, recolorir, aplicar sombras ou recriar com outra fonte.
