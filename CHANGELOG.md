# Changelog

Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/); versões em [SemVer](https://semver.org/lang/pt-BR/).

## [1.4.1] — 2026-12-10
### Alterado
- Maná (app 1.2.2): política de privacidade e termos versão 1.1. Banners em Hoje, Bíblia e Ouvir (no máximo um por tela),
  código de acesso de revisão guardado só no aparelho, notificações em tempo real da Google Play ao RevenueCat,
  "Perfil › Minha assinatura" e nome civil completo do responsável (Gabriel Stefani da Silva Santos).

## [1.4.0] — 2026-12-10
### Adicionado
- Página oficial do Maná (`mana.html`) com capturas reais, funcionalidades, Maná Plus, gerenciamento de assinatura,
  exclusão de dados, suporte e créditos da Bíblia Livre.
- Política de privacidade (`mana-privacidade.html`) e termos de uso (`mana-termos.html`) específicos do Maná, versão 1.0.

## [1.3.0] — 2026-12-10
### Alterado
- Política de privacidade **1.4 definitiva** (aviso removido): seção 7 remete o tratamento das conversas
  aos termos, configurações de conta e políticas de privacidade da Anthropic e da OpenAI, e descreve a
  minimização (sem nome de avaliadores; e-mails e números longos mascarados nos textos de avaliações).

## [1.2.0] — 2026-12-10
### Alterado
- Termos de uso **1.3 definitivos** (aviso de rascunho removido): identificação de Gabriel Stefani,
  pessoa física, responsável pela marca Studio GGM.
- Política de privacidade 1.3: controlador identificado (Gabriel Stefani), canal do titular, direitos do
  art. 18 da LGPD e reclamação à ANPD. Aviso reduzido a um único item pendente: confirmar a configuração
  de treinamento das contas dos assistentes de IA (seção 7).

## [1.1.0] — 2026-12-10
### Alterado
- Política de privacidade e termos de uso 1.2, ainda em **rascunho para revisão** (aviso mantido):
  escopos OAuth completos (inclui Play Developer Reporting e `admob.monetization`), assistentes de IA
  (Claude e Codex) sem afirmar configuração de treinamento não confirmada, requisitos de Uso Limitado
  do Google detalhados, verificação periódica da autorização, retenção de backups e logs locais,
  e remoção da menção a CPF.
- Arquivo de verificação do Google Search Console na raiz.

## [1.0.0] — 2026-12-10
### Adicionado
- Identidade visual: símbolo (G em traço contínuo com pixel central), logotipo claro e escuro,
  versão monocromática, favicon (16/32/48), ícone Apple, ícone 512 px e imagem de compartilhamento.
- Paleta (Tinta, Índigo, Índigo escuro, Brasa, Névoa, Grafite), tipografia de sistema e manual em `marca.html`.
- Páginas: início, sobre, aplicativos, automação, privacidade, termos, suporte e 404.
- Política de privacidade e termos de uso em **rascunho para revisão** (aviso visível nas páginas).
- `app-ads.txt` com o publisher do AdMob da Studio GGM.
- `robots.txt`, `sitemap.xml`, metadados Open Graph, URLs canônicas e CSP sem scripts.
- Gerador de páginas (`ferramentas/build.ps1`), gerador de imagens e servidor local de teste.

### Base
- Partiu do rascunho local de 2026-12-09 (nunca publicado), com textos revisados e a página Sobre nova.
