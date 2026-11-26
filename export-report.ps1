param([string]$ReportRoot = 'C:\Users\ITALO\Documents\GitHub\Grupo4---Report')
$ErrorActionPreference = 'Stop'
$stem = 'upc-pre-202620-1asi0729-7729-vianexo-report-av2'
$source = Join-Path $ReportRoot "$stem.md"
$htmlPath = Join-Path $ReportRoot "$stem.print.html"
$pdfPath = Join-Path $ReportRoot "$stem.pdf"
$css = Get-Content -LiteralPath (Join-Path $ReportRoot 'report-print.css') -Raw -Encoding UTF8
$body = (ConvertFrom-Markdown -LiteralPath $source).Html
$body = [regex]::Replace($body, '<a\b[^>]*>(.*?)</a>', '$1', [System.Text.RegularExpressions.RegexOptions]::Singleline)
$html = '<!doctype html><html lang="es"><head><meta charset="utf-8"><title>RoadWatch OS - Informe AV2</title><style>' + $css + '</style></head><body>' + $body + '</body></html>'
[System.IO.File]::WriteAllText($htmlPath, $html, [System.Text.UTF8Encoding]::new($false))
$chrome = 'C:\Program Files\Google\Chrome\Application\chrome.exe'
& $chrome --headless --disable-gpu --no-pdf-header-footer --allow-file-access-from-files "--print-to-pdf=$pdfPath" ([uri]$htmlPath).AbsoluteUri | Out-Null
if (-not (Test-Path -LiteralPath $pdfPath)) { throw 'No se generó el PDF.' }
$python = 'C:\Users\ITALO\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe'
& $python -c 'from pypdf import PdfReader,PdfWriter; import sys; r=PdfReader(sys.argv[1]); w=PdfWriter(); w.append_pages_from_reader(r); [p.pop("/Annots",None) for p in w.pages]; w.write(sys.argv[1])' $pdfPath
Remove-Item -LiteralPath $htmlPath
Write-Output $pdfPath
