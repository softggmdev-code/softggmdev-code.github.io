# Servidor estático mínimo para testar o site localmente (não usado na publicação).
# Uso: powershell -NoProfile -ExecutionPolicy Bypass -File ferramentas\servidor-local.ps1 [-Porta 8765]
param([int]$Porta = 8765)
$raiz = Split-Path -Parent $PSScriptRoot
$tipos = @{ '.html'='text/html; charset=utf-8'; '.css'='text/css; charset=utf-8'; '.svg'='image/svg+xml'; '.png'='image/png';
  '.ico'='image/x-icon'; '.txt'='text/plain; charset=utf-8'; '.xml'='application/xml'; '.md'='text/plain; charset=utf-8' }
$l = New-Object System.Net.HttpListener
$l.Prefixes.Add("http://localhost:$Porta/")
$l.Start()
Write-Output "Servindo $raiz em http://localhost:$Porta/"
while ($l.IsListening) {
  $ctx = $l.GetContext()
  $caminho = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath).TrimStart('/')
  if ($caminho -eq '' -or $caminho.EndsWith('/')) { $caminho += 'index.html' }
  $arquivo = [IO.Path]::GetFullPath((Join-Path $raiz $caminho))
  $status = 200
  if (-not $arquivo.StartsWith($raiz) -or -not (Test-Path $arquivo -PathType Leaf)) { $arquivo = Join-Path $raiz '404.html'; $status = 404 }
  $bytes = [IO.File]::ReadAllBytes($arquivo)
  $ext = [IO.Path]::GetExtension($arquivo).ToLower()
  $ctx.Response.StatusCode = $status
  $ctx.Response.ContentType = if ($tipos[$ext]) { $tipos[$ext] } else { 'application/octet-stream' }
  $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
  $ctx.Response.Close()
}
