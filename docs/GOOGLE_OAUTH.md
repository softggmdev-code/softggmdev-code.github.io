# Compatibilidade com a tela de consentimento OAuth do Google

Projeto Google Cloud: `studio-ggm-automation` (nº 718251843416). Status atual: **Teste**, público Externo.
Nada aqui altera o OAuth: são os dados que a tela de consentimento pode usar.

| Campo da Branding | Valor proposto |
|---|---|
| Nome do app | Studio GGM Automação |
| Logotipo (120×120, quadrado) | `assets/marca/icone-512.png` reduzido para 120 px |
| E-mail de suporte | softggmdev@gmail.com (precisa ser da conta ou de um grupo que ela administra) |
| Página inicial | https://softggmdev-code.github.io/automacao.html |
| Política de privacidade | https://softggmdev-code.github.io/privacidade.html |
| Termos de serviço | https://softggmdev-code.github.io/termos.html |
| Domínio autorizado | `softggmdev-code.github.io` (ver limitação) |

## Requisitos verificados
- Página inicial estática, pública, sem redirecionar e sem ser só tela de login: atende.
- Política de privacidade no mesmo domínio da página inicial, descrevendo como os dados do Google são
  acessados, usados, armazenados e compartilhados, com referência à Política de Dados do Usuário e ao Uso Limitado: atende (rascunho).
- Nome do app e marca na página inicial: atende (a página `automacao.html` identifica a ferramenta).

## Limitação: github.io como domínio autorizado
O Google exige que o domínio autorizado seja verificado no Search Console pela conta do projeto, no nível do
"domínio privado de topo". `github.io` está na Public Suffix List, então `softggmdev-code.github.io` conta como
domínio próprio, e há relatos de erro "Domain not found" com subdomínios do GitHub Pages. A verificação de
propriedade de prefixo de URL (arquivo HTML na raiz) funciona; a aceitação como domínio autorizado só se confirma
na prática. Alternativa: domínio próprio (pago, fora do escopo).

## Quando isso importa
Enquanto o app estiver em **Teste** e só a conta administrativa autorizar, a verificação da marca não é exigida:
os campos acima são opcionais. Eles passam a importar se o app for para **Produção** (decisão do Gabriel), quando
os escopos sensíveis (`androidpublisher`, `cloud-platform`) podem exigir verificação do Google.
