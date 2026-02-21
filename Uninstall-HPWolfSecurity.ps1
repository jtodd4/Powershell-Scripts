$wolfguids=(Get-CimInstance -ClassName Win32_Product | Where-Object Name -eq "HP Wolf Security")
foreach($guid in $wolfguids){

Invoke-CimMethod -InputObject $guid -Method Uninstall

}

$consguid=(Get-CimInstance -ClassName Win32_Product | Where-Object Name -eq "HP Wolf Security - Console")
Invoke-CimMethod -InputObject $consguid -Method Uninstall

$secguid=(Get-CimInstance -ClassName Win32_Product | Where-Object Name -eq "HP Security Update Service")
Invoke-CimMethod -InputObject $secguid -Method Uninstall
