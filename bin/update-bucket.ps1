param([string]$ScoopRoot = (scoop prefix scoop))

$ErrorActionPreference = 'Stop'
$checkver = (Resolve-Path "$ScoopRoot/bin/checkver.ps1").Path
$failed = @()
foreach ($file in Get-ChildItem "$PSScriptRoot/../bucket" -File -Filter '*.json') {
    $original = Get-Content -LiteralPath $file.FullName -Raw
    try {
        $app = $original | ConvertFrom-Json
        if (!$app.checkver -or !$app.autoupdate) {
            throw 'Both checkver and autoupdate are required'
        }
        # Scoop reports some lookup failures through Write-Host even with -ThrowError.
        $log = & $checkver -App $file.FullName -Update -ThrowError 6>&1 | ForEach-Object {
            Write-Host $_ -NoNewline:$_.MessageData.NoNewLine
            $_
        }
        $message = $log -join ''
        $result = Get-Content -LiteralPath $file.FullName -Raw
        $version = ($result | ConvertFrom-Json).version
        if (!$version -or $message -notmatch ([regex]::Escape("$($file.BaseName): $version") + '(?:\s|$)')) {
            throw 'Could not confirm the upstream version'
        }
        if (!($result | Test-Json -SchemaFile "$ScoopRoot/schema.json")) {
            throw 'Invalid Scoop manifest'
        }
    } catch {
        Set-Content -LiteralPath $file.FullName -Value $original -NoNewline -Encoding utf8NoBOM
        Write-Warning "$($file.Name): $_"
        $failed += $file.Name
    }
}
if ($failed) { throw "Failed to update: $($failed -join ', ')" }
