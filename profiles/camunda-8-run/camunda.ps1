param(
    [Parameter(Mandatory)][ValidateSet('start','stop','check')][string]$Action,
    [string]$Runtime,
    [ValidateRange(1,65535)][int]$Port=8080
)
$ErrorActionPreference='Stop'
if (-not $IsWindows) { throw 'Dieser geprüfte Helfer ist für PowerShell 7 unter Windows. Andere Plattformen siehe PROFILE.md.' }
$repoRoot=Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
if (-not $Runtime) { $Runtime=Join-Path $repoRoot '.local/camunda/c8run-8.10.12' }
$runtimePath=(Resolve-Path -LiteralPath $Runtime).Path
$launcher=Join-Path $runtimePath 'c8run.exe'
$java=Join-Path $runtimePath 'jre/bin/java.exe'
if (!(Test-Path -LiteralPath $launcher -PathType Leaf) -or !(Test-Path -LiteralPath $java -PathType Leaf)) { throw 'Camunda 8 Run mit gebündeltem Java fehlt. Siehe PROFILE.md.' }
$config=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot 'camunda-local.yaml')).Path
$relativeConfig=[IO.Path]::GetRelativePath($runtimePath,$config)
if ($Action -ne 'stop') {
    $java=(Resolve-Path -LiteralPath $java).Path
    $policy=New-Object -ComObject HNetCfg.FwPolicy2
    $currentProfiles=$policy.CurrentProfileTypes
    foreach ($profile in @(1,2,4)) {
        if (($currentProfiles -band $profile) -and ((!$policy.FirewallEnabled($profile)) -or $policy.DefaultInboundAction($profile) -ne 0)) {
            throw 'Aktives Firewallprofil ist nicht mit eingehendem Standard-Block konfiguriert; Umgebung gezielt prüfen, keine automatische Änderung.'
        }
    }
    $rules=@($policy.Rules | Where-Object { $_.Enabled -and $_.ApplicationName -eq $java -and $_.Direction -eq 1 -and $_.Protocol -in 17,256 -and $_.Action -eq 1 -and ($_.Profiles -band $currentProfiles) -and $_.RemoteAddresses -notin '127.0.0.1','::1','127.0.0.1,::1' })
    if ($rules.Count) { throw 'Eingehende UDP-Freigabe für diese Java-Laufzeit vorhanden. Gezielte Prüfung/Abhilfe gemäss FIREWALL.md erforderlich.' }
    if ($Action -eq 'check') { Write-Output 'Pfad und grundlegende Firewallbedingungen geprüft; keine Garantie gegen weitere Port-/Gruppenregeln. Siehe FIREWALL.md.'; return }
    $occupied=@(Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue | Where-Object { $_.LocalPort -in @($Port,9600,17600,17601,17602) })
    if ($occupied.Count) { throw 'Benötigte Ports sind bereits belegt. Bestehenden Dienst zuordnen; keine fremden Prozesse stoppen.' }
}
$oldSecrets=$env:C8RUN_SECRETS_DIR;$oldTenants=$env:C8RUN_TENANTS_FILE
Push-Location -LiteralPath $runtimePath
try {
    $env:C8RUN_SECRETS_DIR=Join-Path $runtimePath 'local-secrets'
    $env:C8RUN_TENANTS_FILE=Join-Path $runtimePath 'local-tenants.yaml'
    if ($Action -eq 'start') { & $launcher start --detached --no-browser --disable-connectors --port $Port --config $relativeConfig }
    else { & $launcher stop }
    if ($LASTEXITCODE -ne 0) { throw "Camunda-Befehl fehlgeschlagen: $LASTEXITCODE" }
} finally { $env:C8RUN_SECRETS_DIR=$oldSecrets;$env:C8RUN_TENANTS_FILE=$oldTenants;Pop-Location }
