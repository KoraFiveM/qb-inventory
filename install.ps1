param(
    [Parameter(Mandatory = $true)]
    [string]$QbResourcePath,
    [Parameter(Mandatory = $true)]
    [string]$OxResourcePath
)

$ErrorActionPreference = 'Stop'

$qbRoot = (Resolve-Path -LiteralPath $QbResourcePath).Path
$oxRoot = (Resolve-Path -LiteralPath $OxResourcePath).Path
$qbHtml = Join-Path $qbRoot 'html'
$qbImages = Join-Path $qbHtml 'images'
$oxImages = Join-Path $oxRoot 'web\images'

if (-not (Test-Path -LiteralPath $oxImages -PathType Container)) {
    throw "OX image folder does not exist: $oxImages"
}

[System.IO.Directory]::CreateDirectory($qbHtml) | Out-Null

if (Test-Path -LiteralPath $qbImages) {
    $existing = Get-Item -LiteralPath $qbImages -Force
    if ($existing.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
        $resolved = (Resolve-Path -LiteralPath $qbImages).Path.TrimEnd('\', '/')
        $target = $oxImages.TrimEnd('\', '/')
        if ($resolved -ieq $target) {
            Write-Host "Already linked: $qbImages -> $oxImages"
            exit 0
        }
        throw "An existing link points somewhere else: $qbImages -> $resolved"
    }

    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $backup = "$qbImages.backup.$stamp"
    Move-Item -LiteralPath $qbImages -Destination $backup
    Write-Host "Moved existing images to: $backup"
}

$command = 'mklink /J "{0}" "{1}"' -f $qbImages, $oxImages
& $env:ComSpec /d /c $command
if ($LASTEXITCODE -ne 0) {
    throw "Could not create the junction: $qbImages -> $oxImages"
}

Write-Host "Created junction: $qbImages -> $oxImages"
