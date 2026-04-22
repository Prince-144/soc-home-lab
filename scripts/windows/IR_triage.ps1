$case = "C:\SOC\IR_Case_001"
$report = "$case\triage_report.txt"
$time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

function Write-Section($title) {
    $line = "=" * 50
    Write-Host "`n$line" -ForegroundColor Cyan
    Write-Host "  $title" -ForegroundColor Cyan
    Write-Host "$line" -ForegroundColor Cyan
    Add-Content $report "`n$line`n  $title`n$line"
}

function Log($msg) {
    Write-Host $msg
    Add-Content $report $msg
}

Add-Content $report "IR TRIAGE REPORT - Generated: $time"
Write-Host "IR TRIAGE REPORT" -ForegroundColor Green
Write-Host "Saving to: $report"

Write-Section "SYSTEM INFO"
$os = Get-CimInstance Win32_OperatingSystem
Log "Hostname : $($os.CSName)"
Log "OS       : $($os.Caption)"
Log "Boot Time: $($os.LastBootUpTime)"
Log "Scan Time: $time"

Write-Section "LOGGED IN USERS"
query user | ForEach-Object { Log $_ }

Write-Section "LOCAL ADMINISTRATORS"
Get-LocalGroupMember -Group "Administrators" | ForEach-Object {
    Log "  $($_.Name) [$($_.ObjectClass)]"
}

Write-Section "RECENT FAILED LOGINS"
Get-WinEvent -FilterHashtable @{LogName='Security';Id=4625} -MaxEvents 10 -ErrorAction SilentlyContinue |
ForEach-Object {
    $xml = [xml]$_.ToXml()
    $data = $xml.Event.EventData.Data
    $user = ($data | Where-Object {$_.Name -eq 'TargetUserName'}).'#text'
    $ip   = ($data | Where-Object {$_.Name -eq 'IpAddress'}).'#text'
    Log "  $($_.TimeCreated) | User: $user | From: $ip"
}

Write-Section "PROCESSES FROM SUSPICIOUS LOCATIONS"
Get-Process | Where-Object {
    $_.Path -like "*\Temp\*" -or
    $_.Path -like "*\Downloads\*" -or
    $_.Path -like "*\AppData\Local\Temp\*"
} | ForEach-Object { Log "  PID:$($_.Id) $($_.Name) - $($_.Path)" }

Write-Section "ACTIVE NETWORK CONNECTIONS"
Get-NetTCPConnection | Where-Object {$_.State -eq 'Established'} |
ForEach-Object {
    $proc = Get-Process -Id $_.OwningProcess -ErrorAction SilentlyContinue
    Log "  $($proc.Name) → $($_.RemoteAddress):$($_.RemotePort)"
}

Write-Section "REGISTRY PERSISTENCE (Run Keys)"
$runKey = "HKLM:\Software\Microsoft\Windows\CurrentVersion\Run"
Get-ItemProperty $runKey -ErrorAction SilentlyContinue |
Get-Member -MemberType NoteProperty |
Where-Object {$_.Name -notlike "PS*"} |
ForEach-Object { Log "  $($_.Name)" }

Write-Section "SCHEDULED TASKS"
Get-ScheduledTask | Where-Object {$_.State -eq 'Ready'} |
ForEach-Object { Log "  $($_.TaskPath)$($_.TaskName)" }

Write-Section "DNS CACHE"
Get-DnsClientCache | ForEach-Object { Log "  $($_.Entry) → $($_.Data)" }

Log "`nReport saved to: $report"
Write-Host "`nDone! Report saved to: $report" -ForegroundColor Green
