Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   WINDOWS SOC THREAT HUNTER v1.0      " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$SysmonLog = 'Microsoft-Windows-Sysmon/Operational'
$SecLog = 'Security'

Write-Host "`n[1] RECENT PROCESS CREATIONS (last 10)" -ForegroundColor Yellow
Get-WinEvent -FilterHashtable @{LogName=$SysmonLog; Id=1} -MaxEvents 10 -ErrorAction SilentlyContinue |
ForEach-Object {
    $xml = [xml]$_.ToXml()
    $data = $xml.Event.EventData.Data
    $image = ($data | Where-Object {$_.Name -eq 'Image'}).'#text'
    $parent = ($data | Where-Object {$_.Name -eq 'ParentImage'}).'#text'
    $cmdline = ($data | Where-Object {$_.Name -eq 'CommandLine'}).'#text'
    Write-Host "  Time   : $($_.TimeCreated)" -ForegroundColor Gray
    Write-Host "  Process: $image" -ForegroundColor White
    Write-Host "  Parent : $parent" -ForegroundColor Gray
    Write-Host "  CmdLine: $cmdline" -ForegroundColor Gray
    Write-Host ""
}

Write-Host "`n[2] NETWORK CONNECTIONS (last 10)" -ForegroundColor Yellow
Get-WinEvent -FilterHashtable @{LogName=$SysmonLog; Id=3} -MaxEvents 10 -ErrorAction SilentlyContinue |
ForEach-Object {
    $xml = [xml]$_.ToXml()
    $data = $xml.Event.EventData.Data
    $image = ($data | Where-Object {$_.Name -eq 'Image'}).'#text'
    $destIp = ($data | Where-Object {$_.Name -eq 'DestinationIp'}).'#text'
    $destPort = ($data | Where-Object {$_.Name -eq 'DestinationPort'}).'#text'
    Write-Host "  Process : $image" -ForegroundColor White
    Write-Host "  Dest IP : $destIp : $destPort" -ForegroundColor Gray
    Write-Host ""
}

Write-Host "`n[3] FAILED LOGINS (last 10)" -ForegroundColor Yellow
Get-WinEvent -FilterHashtable @{LogName=$SecLog; Id=4625} -MaxEvents 10 -ErrorAction SilentlyContinue |
ForEach-Object {
    Write-Host "  $($_.TimeCreated) - $($_.Message.Substring(0,120))" -ForegroundColor Gray
}

Write-Host "`n[4] DNS QUERIES (last 10)" -ForegroundColor Yellow
Get-WinEvent -FilterHashtable @{LogName=$SysmonLog; Id=22} -MaxEvents 10 -ErrorAction SilentlyContinue |
ForEach-Object {
    $xml = [xml]$_.ToXml()
    $data = $xml.Event.EventData.Data
    $image = ($data | Where-Object {$_.Name -eq 'Image'}).'#text'
    $query = ($data | Where-Object {$_.Name -eq 'QueryName'}).'#text'
    Write-Host "  $image → $query" -ForegroundColor Gray
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "   SCAN COMPLETE" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
