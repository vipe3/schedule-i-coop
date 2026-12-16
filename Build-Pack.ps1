param(
    [Parameter(Mandatory)][string]$ArchiveDirectory,
    [Parameter(Mandatory)][string]$OutputZip
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$packages = (Get-Content -Raw -LiteralPath "$PSScriptRoot/night-shift.json" | ConvertFrom-Json).packages |
    Where-Object stage -eq 'baseline'
$cache = (Resolve-Path -LiteralPath $ArchiveDirectory).Path
$output = [IO.Path]::GetFullPath($OutputZip)
if (Test-Path -LiteralPath $output) { throw 'Choose a new output ZIP.' }
$archives = @{}
foreach ($file in Get-ChildItem -LiteralPath $cache -Filter '*.zip' -File) {
    $archives[(Get-FileHash -LiteralPath $file.FullName).Hash] = $file.FullName
}
$missing = @($packages | Where-Object { $_.source -match 'nexusmods.com' -and !$archives[$_.zip_sha256] })
if ($missing.Count) {
    foreach ($pkg in $missing) { Write-Warning "$($pkg.name) $($pkg.version) $($pkg.source)" }
    throw 'Supply the missing original archives in ArchiveDirectory.'
}
$stage = Join-Path $cache ('stage-' + [guid]::NewGuid())
New-Item -ItemType Directory -Path $stage | Out-Null
foreach ($pkg in $packages) {
    $archive = $archives[$pkg.zip_sha256]
    if (!$archive) {
        $url = $pkg.source
        if ($pkg.name -eq 'MelonLoader') {
            $url = $url.Replace('/tag/', '/download/') + '/MelonLoader.x64.zip'
        }
        $archive = Join-Path $cache "$($pkg.name)-$($pkg.version).zip"
        if (Test-Path -LiteralPath $archive) { throw "Unexpected existing archive $archive" }
        Write-Host "Fetching $($pkg.name) $($pkg.version)"
        $temp = "$archive.$([guid]::NewGuid()).part"
        Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $temp -TimeoutSec 120
        if ((Get-FileHash -LiteralPath $temp).Hash -ne $pkg.zip_sha256) { throw "Archive mismatch for $($pkg.name)" }
        [IO.File]::Move($temp, $archive)
    }
    if ($pkg.name -eq 'MelonLoader') {
        [IO.Compression.ZipFile]::ExtractToDirectory($archive, $stage)
        continue
    }
    $zip = [IO.Compression.ZipFile]::OpenRead($archive)
    try {
        foreach ($item in $pkg.check_files.psobject.Properties) {
            $matchesByName = @($zip.Entries | Where-Object {
                [IO.Path]::GetFileName($_.FullName) -eq [IO.Path]::GetFileName($item.Name)
            })
            if ($matchesByName.Count -ne 1) { throw "Expected one entry for $($item.Name)" }
            $path = Join-Path $stage $item.Name
            New-Item -ItemType Directory -Force -Path (Split-Path -Parent $path) | Out-Null
            if ($pkg.name -eq 'Coordinated Police') {
                $stock = Join-Path $cache "stock-$([guid]::NewGuid()).dll"
                [IO.Compression.ZipFileExtensions]::ExtractToFile($matchesByName[0], $stock)
                & "$PSScriptRoot/Patch-CoordinatedPolice.ps1" -GameDirectory $stage -StockDll $stock -OutputDll $path
            } else {
                [IO.Compression.ZipFileExtensions]::ExtractToFile($matchesByName[0], $path)
            }
        }
    } finally { $zip.Dispose() }
}
& "$PSScriptRoot/Verify-Pack.ps1" -GameDirectory $stage
$pending = "$output.$([guid]::NewGuid()).part"
[IO.Compression.ZipFile]::CreateFromDirectory($stage, $pending)
[IO.File]::Move($pending, $output)
Get-FileHash -LiteralPath $output
