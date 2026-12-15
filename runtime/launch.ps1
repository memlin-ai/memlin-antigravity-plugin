$ErrorActionPreference = 'Stop'
foreach ($name in @('NODE_OPTIONS','NODE_PATH','LD_PRELOAD','DYLD_INSERT_LIBRARIES','ELECTRON_RUN_AS_NODE')) { [Environment]::SetEnvironmentVariable($name, $null, 'Process') }
$root = Join-Path $env:USERPROFILE '.config/memlin/runtimes'
$release = (Get-Content -LiteralPath (Join-Path $root 'current') -Raw).Trim()
if ($release -notmatch '^node-24[.][a-zA-Z0-9.-]+$') { throw 'Memlin runtime needs repair. Open Companion.' }
& (Join-Path $root "$release/node.exe") @args
exit $LASTEXITCODE
