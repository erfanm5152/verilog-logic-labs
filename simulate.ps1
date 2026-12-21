$ErrorActionPreference = 'Stop'
Push-Location -LiteralPath $PSScriptRoot
try {
    New-Item -ItemType Directory -Path build -Force | Out-Null
    & iverilog -g2012 -s tb_logic -o build/logic.vvp rtl/parity.sv rtl/encoding.sv rtl/comparator.sv sim/tb_logic.sv
    if ($LASTEXITCODE -ne 0) { throw 'Compilation failed.' }
    & vvp build/logic.vvp
    if ($LASTEXITCODE -ne 0) { throw 'Simulation failed.' }
} finally {
    Pop-Location
}
