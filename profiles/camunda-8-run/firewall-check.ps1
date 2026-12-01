# Rein lesende Auswertung. Policy wird vom Starthelfer per HNetCfg.FwPolicy2 gelesen.
function Get-CamundaProfileNames {
    param([int]$Mask)
    $names = foreach ($item in @(@(1,'Domäne'),@(2,'Privat'),@(4,'Öffentlich'))) {
        if ($Mask -band $item[0]) { $item[1] }
    }
    return ($names -join ', ')
}

function Assert-CamundaFirewall {
    param([Parameter(Mandatory)]$Policy, [Parameter(Mandatory)][string]$JavaPath)
    $active = $Policy.CurrentProfileTypes
    foreach ($profile in @(1,2,4)) {
        if (($active -band $profile) -and ((!$Policy.FirewallEnabled($profile)) -or $Policy.DefaultInboundAction($profile) -ne 0)) {
            throw "Firewallprüfung: Java=$JavaPath; Profil=$(Get-CamundaProfileNames $profile). Aktive Firewall mit eingehendem Standard-Block erforderlich. Administrative Klärung nach FIREWALL.md; Regeländerungen nur separat und ausdrücklich freigegeben. Nichts geändert."
        }
    }
    $rules = @($Policy.Rules | Where-Object {
        $_.Enabled -and $_.ApplicationName -eq $JavaPath -and $_.Direction -eq 1 -and
        $_.Protocol -in 17,256 -and $_.Action -eq 1 -and ($_.Profiles -band $active) -and
        $_.RemoteAddresses -notin '127.0.0.1','::1','127.0.0.1,::1'
    })
    if ($rules.Count) {
        $details = $rules | ForEach-Object {
            "Regelname=$($_.Name); Profile=$(Get-CamundaProfileNames $_.Profiles); aktive betroffene Profile=$(Get-CamundaProfileNames ($_.Profiles -band $active)); Gegenstellen=$($_.RemoteAddresses)"
        }
        throw "Starthelfer verweigert den Start: eingehende UDP-/Alle-Protokolle-Freigabe für Java=$JavaPath. $($details -join ' | '). Der lokale Verbund braucht diese Freigabe nicht. Administrative Klärung nach FIREWALL.md: genau diese Regel prüfen; Änderung nur als separater, ausdrücklich freigegebener Schritt. Nichts geändert."
    }
}
