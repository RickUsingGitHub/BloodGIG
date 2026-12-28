$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$tools = "C:\Users\Richa\.gemini\antigravity\scratch\prism-bastion\tools"
$blood = "$tools\blood\bin\blood.exe"
$env:PATH = "$tools\blood\bin;C:\Program Files\LLVM\bin;$env:PATH"
$env:BLOOD_CC = "C:\Program Files\LLVM\bin\clang.exe"
$env:BLOOD_WASM_LD = "C:\Program Files\LLVM\bin\wasm-ld.exe"

$sw = [System.Diagnostics.Stopwatch]::StartNew()
Push-Location $here
& $blood build bloodgig.blood_root -o "$here\docs\bloodgig.wasm" --cdylib --target wasm32-unknown-unknown
$rc = $LASTEXITCODE
Pop-Location
if ($rc -ne 0) { exit $rc }
$sw.Stop()
$bytes = (Get-Item "$here\docs\bloodgig.wasm").Length
Write-Output ("BloodGIG built in {0:N2}s | raw={1} B" -f $sw.Elapsed.TotalSeconds, $bytes)
