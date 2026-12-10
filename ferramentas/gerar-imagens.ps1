# Gera as imagens raster da marca a partir da geometria do símbolo (mesma do simbolo.svg):
# favicon.ico (16/32/48), apple-touch-icon.png (180), icone-512.png e og-image.png (1200x630).
# Uso: powershell -NoProfile -ExecutionPolicy Bypass -File ferramentas\gerar-imagens.ps1
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$raiz = Split-Path -Parent $PSScriptRoot
$destino = Join-Path $raiz 'assets\marca'

function New-Cor([string]$hex) { [System.Drawing.ColorTranslator]::FromHtml($hex) }

function Draw-Simbolo([System.Drawing.Graphics]$g, [single]$x, [single]$y, [single]$tam) {
  $k = $tam / 64.0
  $g.SmoothingMode = 'AntiAlias'
  $g.PixelOffsetMode = 'HighQuality'
  # Fundo arredondado com degradê
  $r = 16 * $k
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $path.AddArc($x, $y, 2*$r, 2*$r, 180, 90)
  $path.AddArc($x + $tam - 2*$r, $y, 2*$r, 2*$r, 270, 90)
  $path.AddArc($x + $tam - 2*$r, $y + $tam - 2*$r, 2*$r, 2*$r, 0, 90)
  $path.AddArc($x, $y + $tam - 2*$r, 2*$r, 2*$r, 90, 90)
  $path.CloseFigure()
  $rect = New-Object System.Drawing.RectangleF($x, $y, $tam, $tam)
  $grad = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect, (New-Cor '#5B4BFF'), (New-Cor '#2A1F9E'), 45.0)
  $g.FillPath($grad, $path)
  # Arco do G: centro (32,32), raio 15, de -50° até 0° pelo caminho longo (310°)
  $pen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, [single](6 * $k))
  $pen.StartCap = 'Round'; $pen.EndCap = 'Round'; $pen.LineJoin = 'Round'
  $cx = $x + 32*$k; $cy = $y + 32*$k; $rr = 15*$k
  $arco = New-Object System.Drawing.Drawing2D.GraphicsPath
  $arco.AddArc([single]($cx-$rr), [single]($cy-$rr), [single](2*$rr), [single](2*$rr), -50, -310)
  $arco.AddLine([single]($cx+$rr), [single]$cy, [single]($x + 40*$k), [single]$cy)
  $g.DrawPath($pen, $arco)
  # Pixel central
  $brasa = New-Object System.Drawing.SolidBrush((New-Cor '#FF6B4A'))
  $g.FillRectangle($brasa, [single]($x + 28*$k), [single]($y + 28*$k), [single](8*$k), [single](8*$k))
}

function Save-Simbolo([int]$tam, [string]$arquivo) {
  $bmp = New-Object System.Drawing.Bitmap($tam, $tam)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.Clear([System.Drawing.Color]::Transparent)
  Draw-Simbolo $g 0 0 $tam
  $g.Dispose()
  $bmp.Save($arquivo, [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
}

Save-Simbolo 180 (Join-Path $destino 'apple-touch-icon.png')
Save-Simbolo 512 (Join-Path $destino 'icone-512.png')

# favicon.ico com PNGs embutidos (16, 32, 48)
$tamanhos = 16, 32, 48
$pngs = foreach ($t in $tamanhos) {
  $tmp = [IO.Path]::GetTempFileName()
  Save-Simbolo $t $tmp
  $bytes = [IO.File]::ReadAllBytes($tmp); Remove-Item $tmp
  ,$bytes
}
$ms = New-Object IO.MemoryStream
$bw = New-Object IO.BinaryWriter($ms)
$bw.Write([UInt16]0); $bw.Write([UInt16]1); $bw.Write([UInt16]$tamanhos.Count)
$offset = 6 + 16 * $tamanhos.Count
for ($i = 0; $i -lt $tamanhos.Count; $i++) {
  $bw.Write([byte]$tamanhos[$i]); $bw.Write([byte]$tamanhos[$i]); $bw.Write([byte]0); $bw.Write([byte]0)
  $bw.Write([UInt16]1); $bw.Write([UInt16]32)
  $bw.Write([UInt32]$pngs[$i].Length); $bw.Write([UInt32]$offset)
  $offset += $pngs[$i].Length
}
foreach ($p in $pngs) { $bw.Write($p) }
[IO.File]::WriteAllBytes((Join-Path $raiz 'favicon.ico'), $ms.ToArray())

# Imagem de compartilhamento (Open Graph) 1200x630
$bmp = New-Object System.Drawing.Bitmap(1200, 630)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = 'AntiAlias'; $g.TextRenderingHint = 'AntiAliasGridFit'
$g.Clear((New-Cor '#0D1024'))
$grade = New-Object System.Drawing.Pen((New-Cor '#1A1F3D'), 1)
for ($gx = 0; $gx -le 1200; $gx += 40) { $g.DrawLine($grade, $gx, 0, $gx, 630) }
for ($gy = 0; $gy -le 630; $gy += 40) { $g.DrawLine($grade, 0, $gy, 1200, $gy) }
Draw-Simbolo $g 96 220 160
$branco = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$cinza = New-Object System.Drawing.SolidBrush((New-Cor '#B9BDD6'))
$fTitulo = New-Object System.Drawing.Font('Segoe UI Semibold', 66, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
$fSub = New-Object System.Drawing.Font('Segoe UI', 30, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
$g.DrawString('Studio GGM', $fTitulo, $branco, 300, 241)
$g.DrawString('Aplicativos e soluções digitais', $fSub, $cinza, 304, 335)
$brasa = New-Object System.Drawing.SolidBrush((New-Cor '#FF6B4A'))
$g.FillRectangle($brasa, 304, 401, 56, 6)
$g.Dispose()
$bmp.Save((Join-Path $destino 'og-image.png'), [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
Write-Output 'Imagens geradas.'
