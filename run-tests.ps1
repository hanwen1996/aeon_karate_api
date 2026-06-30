param(
    [string]$Token = $env:GOREST_TOKEN
)

$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($Token)) {
    $tokenFile = Join-Path $PSScriptRoot '.gorest-token'
    if (Test-Path -LiteralPath $tokenFile) {
        $Token = (Get-Content -Raw -LiteralPath $tokenFile).Trim()
    }
}

if ([string]::IsNullOrWhiteSpace($Token)) {
    throw 'A GoRest token is required. Run: .\run-tests.ps1 -Token "YOUR_TOKEN"'
}

$microsoftJdk = Get-ChildItem (Join-Path $HOME '.jdks\ms-*') -Directory -ErrorAction SilentlyContinue |
    Sort-Object Name -Descending |
    Select-Object -First 1
if ($microsoftJdk) {
    $env:JAVA_HOME = $microsoftJdk.FullName
    $env:Path = "$($env:JAVA_HOME)\bin;$env:Path"
}

$env:GOREST_TOKEN = $Token
& "$PSScriptRoot\mvnw.cmd" clean test
$testExitCode = $LASTEXITCODE

if ($testExitCode -eq 0) {
    $report = Join-Path $PSScriptRoot 'target\karate-reports\karate-summary.html'
    if (Test-Path -LiteralPath $report) {
        Write-Host 'Opening Karate test report...'
        Start-Process $report
    }
}

exit $testExitCode
