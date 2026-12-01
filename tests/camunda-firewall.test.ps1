$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '../profiles/camunda-8-run/firewall-check.ps1')
$java='C:\fixture\jre\bin\java.exe'
$script:count=0
function Check-Case($Name,$Overrides,$Expected,$Active=2,$Enabled=$true,$Inbound=0) {
    $rule=@{Name='Fixture UDP';Enabled=$true;ApplicationName=$java;Direction=1;Protocol=17;Action=1;Profiles=2;RemoteAddresses='*'}
    foreach($key in $Overrides.Keys){$rule[$key]=$Overrides[$key]}
    $policy=[pscustomobject]@{CurrentProfileTypes=$Active;Rules=@([pscustomobject]$rule);Enabled=$Enabled;Inbound=$Inbound}
    $policy | Add-Member ScriptMethod FirewallEnabled {param($p) return $this.Enabled}
    $policy | Add-Member ScriptMethod DefaultInboundAction {param($p) return $this.Inbound}
    $before=$policy | ConvertTo-Json -Depth 8
    $message=''
    try {Assert-CamundaFirewall -Policy $policy -JavaPath $java} catch {$message=$_.Exception.Message}
    if ($Expected -eq '') {if($message){throw "$Name unexpected: $message"}}
    else {
        if($message -notmatch $Expected -or !$message.Contains($java) -or $message -notmatch 'Administrative Klärung' -or $message -notmatch 'Nichts geändert'){throw "$Name missing diagnostic: $message"}
    }
    if(($policy | ConvertTo-Json -Depth 8) -cne $before){throw "$Name mutated policy"}
    $script:count++
}
Check-Case 'private broad UDP' @{} 'Fixture UDP; Profile=Privat; aktive betroffene Profile=Privat'
Check-Case 'all protocols all profiles' @{Protocol=256;Profiles=2147483647} 'Profile=Domäne, Privat, Öffentlich; aktive betroffene Profile=Privat, Öffentlich' 6
Check-Case 'disabled rule' @{Enabled=$false} ''
Check-Case 'TCP only' @{Protocol=6} ''
Check-Case 'outbound only' @{Direction=2} ''
Check-Case 'block rule' @{Action=0} ''
Check-Case 'other Java' @{ApplicationName='C:\other\java.exe'} ''
Check-Case 'inactive profile' @{Profiles=4} ''
Check-Case 'loopback only' @{RemoteAddresses='127.0.0.1,::1'} ''
Check-Case 'firewall disabled' @{} 'Profil=Privat' 2 $false
Check-Case 'inbound allow default' @{} 'Profil=Privat' 2 $true 1
# Parse both scripts without executing any launcher or real firewall mutation.
foreach($file in @('camunda.ps1','firewall-check.ps1')){
    $tokens=$null;$errors=$null
    [void][System.Management.Automation.Language.Parser]::ParseFile((Join-Path $PSScriptRoot "../profiles/camunda-8-run/$file"),[ref]$tokens,[ref]$errors)
    if($errors.Count){throw ($errors | Out-String)}
}
@{cases=$script:count;policyUnchanged=$true;syntax='ok'} | ConvertTo-Json -Compress
