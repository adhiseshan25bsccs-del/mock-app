param(
    [switch]$Release
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

Push-Location $PSScriptRoot
try {
    flutter pub get

    $arguments = @('run', '-d', 'chrome', '--web-port=8080')
    $localConfig = Join-Path $PSScriptRoot 'config\app_config.local.json'
    if (Test-Path $localConfig) {
        $arguments += @('--dart-define-from-file', $localConfig)
    }
    if ($Release) {
        $arguments += '--release'
    }

    & flutter @arguments
    exit $LASTEXITCODE
} finally {
    Pop-Location
}
