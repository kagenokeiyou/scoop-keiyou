$ErrorActionPreference = 'Stop'
$readme = Join-Path $PSScriptRoot '../README.md'
$content = Get-Content -LiteralPath $readme -Raw
$start = '<!-- apps:start -->'
$end = '<!-- apps:end -->'
$pattern = [regex]"(?s)$start.*?$end"
if ($pattern.Matches($content).Count -ne 1) { throw 'Expected one app list in README.md' }

function Format-Cell([string]$value) {
    ($value -replace '[\r\n]+', ' ').Replace('|', '&#124;')
}

$labels = @{ '64bit' = 'x64'; '32bit' = 'x86'; arm64 = 'ARM64' }
$rows = foreach ($file in Get-ChildItem "$PSScriptRoot/../bucket" -File -Filter '*.json' | Sort-Object Name) {
    $app = Get-Content -LiteralPath $file.FullName -Raw | ConvertFrom-Json
    $package = $file.BaseName
    $name = if ($app.shortcuts) { $app.shortcuts[0][1] } else { $package }
    $arch = if ($app.architecture) {
        ($app.architecture.psobject.Properties.Name | ForEach-Object { $labels[$_] ?? $_ }) -join ', '
    } else { '通用' }
    '| [{0}]({1}) | [`{2}`](bucket/{3}) | {4} | {5} | {6} |' -f (
        (Format-Cell $name), $app.homepage, $package, $file.Name,
        (Format-Cell $app.version), (Format-Cell $app.description), $arch
    )
}

$nl = if ($content.Contains("`r`n")) { "`r`n" } else { "`n" }
$table = @(
    $start
    '| 软件 | 包名 | 版本 | 功能 | 架构 |'
    '| --- | --- | --- | --- | --- |'
    $rows
    $end
) -join $nl
$updated = $pattern.Replace($content, { $table })
if ($updated -cne $content) {
    Set-Content -LiteralPath $readme -Value $updated -NoNewline -Encoding utf8NoBOM
}
