# Gera as páginas HTML da raiz a partir de fonte/_layout.html e fonte/paginas/*.html.
# Uso (na raiz do repositório):  powershell -NoProfile -ExecutionPolicy Bypass -File ferramentas\build.ps1
# Cada página em fonte/paginas começa com um bloco de metadados:
# <!--
# titulo: Título da aba
# descricao: Descrição para buscadores
# nav: inicio | sobre | aplicativos | automacao | suporte | (vazio)
# main: doc            (opcional, classe do <main>)
# raiz: /              (opcional; padrão: caminho relativo)
# robots: noindex      (opcional)
# -->
$ErrorActionPreference = 'Stop'
$raizRepo = Split-Path -Parent $PSScriptRoot
$utf8 = New-Object System.Text.UTF8Encoding($false)
$base = 'https://softggmdev-code.github.io/'
$versao = ([IO.File]::ReadAllText((Join-Path $raizRepo 'VERSION'), $utf8)).Trim()
$layout = [IO.File]::ReadAllText((Join-Path $raizRepo 'fonte\_layout.html'), $utf8)

$menu = @(
  @{ id = 'inicio';      rotulo = 'Início';      href = '' },
  @{ id = 'sobre';       rotulo = 'Sobre';       href = 'sobre.html' },
  @{ id = 'aplicativos'; rotulo = 'Aplicativos'; href = 'aplicativos.html' },
  @{ id = 'automacao';   rotulo = 'Automação';   href = 'automacao.html' },
  @{ id = 'suporte';     rotulo = 'Suporte';     href = 'suporte.html' }
)

$geradas = 0
Get-ChildItem (Join-Path $raizRepo 'fonte\paginas') -Filter *.html | ForEach-Object {
  $texto = [IO.File]::ReadAllText($_.FullName, $utf8)
  $m = [regex]::Match($texto, '^\s*<!--(.*?)-->', 'Singleline')
  if (-not $m.Success) { throw "Sem bloco de metadados: $($_.Name)" }
  $meta = @{}
  foreach ($linha in ($m.Groups[1].Value -split "`r?`n")) {
    if ($linha -match '^\s*([a-z_]+)\s*:\s*(.*)$') { $meta[$matches[1]] = $matches[2].Trim() }
  }
  $conteudo = $texto.Substring($m.Length).Trim("`r", "`n")
  $raiz = if ($meta.raiz) { $meta.raiz } else { '' }
  $hrefInicio = if ($raiz) { $raiz } else { './' }

  $nav = ($menu | ForEach-Object {
    $href = if ($_.href) { "$raiz$($_.href)" } else { $hrefInicio }
    $atual = if ($meta.nav -eq $_.id) { ' aria-current="page"' } else { '' }
    "          <li><a href=`"$href`"$atual>$($_.rotulo)</a></li>"
  }) -join "`n"

  $nome = $_.Name
  $canonical = if ($nome -eq 'index.html') { $base } else { "$base$nome" }
  $robots = if ($meta.robots) { "  <meta name=`"robots`" content=`"$($meta.robots)`">`n" } else { '' }
  $mainClass = if ($meta.main) { " class=`"$($meta.main)`"" } else { '' }
  $raizLayout = if ($raiz) { $raiz } else { '' }

  $html = $layout.Replace('{{TITULO}}', $meta.titulo).
    Replace('{{DESCRICAO}}', $meta.descricao).
    Replace('{{CANONICAL}}', $canonical).
    Replace('{{ROBOTS}}', $robots).
    Replace('{{NAV}}', $nav).
    Replace('{{MAIN_CLASS}}', $mainClass).
    Replace('{{VERSAO}}', $versao).
    Replace('{{CONTEUDO}}', $conteudo)
  # {{RAIZ}} vazio vira caminho relativo; o href da marca precisa de ./ nesse caso.
  $html = $html.Replace('href="{{RAIZ}}"', "href=`"$hrefInicio`"").Replace('{{RAIZ}}', $raizLayout)
  if ($html -match '\{\{[A-Z_]+\}\}') { throw "Marcador não substituído em $nome" }
  [IO.File]::WriteAllText((Join-Path $raizRepo $nome), $html, $utf8)
  $geradas++
}
Write-Output "Páginas geradas: $geradas (versão $versao)"
