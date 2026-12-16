param(
    [Parameter(Mandatory)]
    [string]$OutputDirectory
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$manifest = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'manifest.json') -Raw | ConvertFrom-Json
$destination = [IO.Path]::GetFullPath($OutputDirectory)
if (Test-Path -LiteralPath $destination) {
    throw 'Choose a new output directory. This script stages files for review.'
}
$parent = Split-Path -Parent $destination
if (!(Test-Path -LiteralPath $parent -PathType Container)) {
    throw 'The output directory must have an existing parent directory.'
}

$pending = Join-Path $parent ('.night-shift-' + [guid]::NewGuid())
$payload = Join-Path $pending 'payload'
$download = Join-Path $pending 'package.zip'
New-Item -ItemType Directory -Path $payload | Out-Null
try {
    foreach ($package in $manifest.packages) {
        Write-Host "Downloading $($package.name) $($package.version)"
        Invoke-WebRequest -UseBasicParsing -Uri $package.source -OutFile $download -TimeoutSec 90
        if ((Get-FileHash -LiteralPath $download -Algorithm SHA256).Hash -ne $package.sha256) {
            throw "Archive checksum mismatch for $($package.name)."
        }

        if ($package.extract_all) {
            [IO.Compression.ZipFile]::ExtractToDirectory($download, $payload)
            continue
        }

        $archive = [IO.Compression.ZipFile]::OpenRead($download)
        try {
            foreach ($file in $package.files) {
                $entry = $archive.GetEntry($file.archive_path)
                if ($null -eq $entry) { throw "Missing archive entry $($file.archive_path)." }
                $target = Join-Path $payload $file.install_path
                New-Item -ItemType Directory -Force -Path (Split-Path -Parent $target) | Out-Null
                [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $target)
            }
        }
        finally {
            $archive.Dispose()
        }
    }
    [IO.Directory]::Move($payload, $destination)
    Write-Host "Verified pack staged at $destination"
}
finally {
    $resolved = (Get-Item -LiteralPath $pending).FullName
    if ((Split-Path -Parent $resolved) -ne $parent -or (Split-Path -Leaf $resolved) -notmatch '^\.night-shift-[0-9a-f-]{36}$') {
        throw "Unexpected staging location: $resolved"
    }
    Remove-Item -LiteralPath $resolved -Recurse -Force
}
