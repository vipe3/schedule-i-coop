param(
    [Parameter(Mandatory)][string]$GameDirectory,
    [Parameter(Mandatory)][string]$StockDll,
    [Parameter(Mandatory)][string]$OutputDll
)
$ErrorActionPreference = 'Stop'
$stock = '56d2556b4d50fd8bb5e68d9e984ce96731b3bb3d9ba2286d9fc2ac0bcd56819f'
$expected = '9dfda36db8b2b3cae6158e7d0560978efd430081181e226955d2cbeedc7d0732'
if ((Get-FileHash -LiteralPath $StockDll).Hash -ne $stock) { throw 'Expected stock Coordinated Police 0.9.0.' }
if (Test-Path -LiteralPath $OutputDll) { throw 'Use a new staging output path.' }
Add-Type -Path (Join-Path $GameDirectory 'MelonLoader/net6/Mono.Cecil.dll')
$assembly = [Mono.Cecil.AssemblyDefinition]::ReadAssembly((Resolve-Path -LiteralPath $StockDll).Path)
try {
    $update = $assembly.MainModule.GetType('CoordinatedPolice.Main').Methods | Where-Object Name -eq OnUpdate
    $calls = @($update.Body.Instructions | Where-Object { $_.Operand.FullName -eq 'System.Void CoordinatedPolice.ConeCop::tick()' })
    if ($calls.Count -ne 1) { throw 'Unexpected police update method.' }
    $calls[0].OpCode = [Mono.Cecil.Cil.OpCodes]::Nop
    $calls[0].Operand = $null
    $assembly.Write([IO.Path]::GetFullPath($OutputDll))
} finally { $assembly.Dispose() }
if ((Get-FileHash -LiteralPath $OutputDll).Hash -ne $expected) { throw 'Generated DLL differs from the host. Do not install it.' }
Write-Output 'Verified police patch against the host checksum.'

