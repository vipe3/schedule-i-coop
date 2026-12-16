param([Parameter(Mandatory)][string]$GameDirectory)
$ErrorActionPreference = 'Stop'
$pack = Get-Content -LiteralPath "$PSScriptRoot/night-shift.json" -Raw | ConvertFrom-Json
$failed = 0
$count = 0
foreach ($pkg in $pack.packages | Where-Object stage -eq 'baseline') {
    foreach ($item in $pkg.check_files.psobject.Properties) {
        $count++
        $path = Join-Path $GameDirectory $item.Name
        if (!(Test-Path -LiteralPath $path -PathType Leaf)) {
            Write-Warning "Missing $($item.Name)"
            $failed++
        } elseif ((Get-FileHash -LiteralPath $path).Hash -ne $item.Value) {
            Write-Warning "Mismatch $($item.Name)"
            $failed++
        }
    }
}
if ($failed -or !$count) { throw "Incomplete pack. $failed failures across $count pinned files." }
Write-Host "$count pinned files match. Verify runtime loading separately."
