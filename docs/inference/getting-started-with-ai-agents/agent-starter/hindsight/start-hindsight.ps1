# Starts the Hindsight server on this PC only. Leave the window open while you
# use your agents. Press Ctrl+C to stop it.
#
# Expects Hindsight in %USERPROFILE%\hindsight-venv (see README.md).
# To use another folder:  .\start-hindsight.ps1 -VenvPath 'D:\hindsight-venv'

param(
    [string]$VenvPath = (Join-Path $env:USERPROFILE 'hindsight-venv'),
    [int]$Port = 8888
)

$ErrorActionPreference = 'Stop'

$server = Join-Path $VenvPath 'Scripts\hindsight-api.exe'
if (-not (Test-Path -LiteralPath $server)) {
    Write-Host "Hindsight isn't installed in $VenvPath." -ForegroundColor Red
    Write-Host 'See "Hindsight by hand" in README.md, or use -VenvPath.'
    exit 1
}

$inUse = Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue
if ($inUse) {
    Write-Host "Port $Port is already in use. Hindsight may already be running." -ForegroundColor Yellow
    Write-Host "Check with: Invoke-RestMethod http://localhost:$Port/health"
    exit 1
}

# Read saved settings directly, in case this window was opened before they were set.
foreach ($name in 'HINDSIGHT_API_LLM_PROVIDER', 'HINDSIGHT_API_LLM_MODEL', 'HINDSIGHT_API_LLM_API_KEY') {
    $current = [Environment]::GetEnvironmentVariable($name, 'Process')
    $saved = [Environment]::GetEnvironmentVariable($name, 'User')
    if (-not $current -and $saved) {
        [Environment]::SetEnvironmentVariable($name, $saved, 'Process')
    }
}

# Hindsight's own default is OpenAI. The guide uses Anthropic.
if (-not $env:HINDSIGHT_API_LLM_PROVIDER) {
    $env:HINDSIGHT_API_LLM_PROVIDER = 'anthropic'
}

# These providers sign in another way or run locally, so they need no key.
$noKeyNeeded = 'chatgpt', 'antigravity', 'claude-code', 'openai-codex', 'ollama', 'lmstudio', 'none'
$provider = $env:HINDSIGHT_API_LLM_PROVIDER
if (($noKeyNeeded -notcontains $provider) -and -not $env:HINDSIGHT_API_LLM_API_KEY) {
    Write-Host "No key found for the '$provider' provider." -ForegroundColor Red
    Write-Host 'Set HINDSIGHT_API_LLM_API_KEY first (step 10.3), then run this again.'
    exit 1
}

# Without these, some characters can crash Python in a Windows console.
$env:PYTHONUTF8 = '1'
$env:PYTHONIOENCODING = 'utf-8'

Write-Host "Starting Hindsight on http://localhost:$Port (provider: $provider)"
Write-Host 'The first start can take several minutes. Press Ctrl+C to stop.'

# 127.0.0.1 means only this PC can connect.
& $server --host 127.0.0.1 --port $Port
exit $LASTEXITCODE
