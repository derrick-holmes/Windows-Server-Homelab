# Get-LabHealth.ps1 - Checks DC01 and builds a web page report

# Collect the info
$os = Get-CimInstance Win32_OperatingSystem
$uptime = (Get-Date) - $os.LastBootUpTime
$services = Get-Service NTDS, DNS, Netlogon | Select-Object Name, Status
$locked = Search-ADAccount -LockedOut | Select-Object Name, SamAccountName
$limit = (Get-ADDefaultDomainPasswordPolicy).LockoutThreshold
$disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{Name="SizeGB"; Expression={[math]::Round($_.Size / 1GB, 1)}},
        @{Name="FreeGB"; Expression={[math]::Round($_.FreeSpace / 1GB, 1)}}

# Turn each piece into HTML
$servicesHtml = $services | ConvertTo-Html -Fragment
$disksHtml = $disks | ConvertTo-Html -Fragment
if ($locked) { $lockedHtml = $locked | ConvertTo-Html -Fragment }
else { $lockedHtml = "<p>None</p>" }

# Build the page
$page = @"
<html><head><title>Lab Health</title><style>
body { font-family: Segoe UI; background: #111827; color: #e5e7eb; padding: 40px; }
h1 { color: #38bdf8; }
table { border-collapse: collapse; }
th, td { padding: 8px 20px; border: 1px solid #374151; text-align: left; }
th { background: #1f2937; }
</style></head><body>
<h1>$env:COMPUTERNAME Health Report</h1>
<p>Generated $(Get-Date)</p>
<h2>Uptime</h2>
<p>$($uptime.Days) days, $($uptime.Hours) hours, $($uptime.Minutes) minutes</p>
<h2>Services</h2> $servicesHtml
<h2>Disk space</h2> $disksHtml
<h2>Locked accounts</h2> $lockedHtml
<p>Lockout limit: $limit wrong passwords</p>
</body></html>
"@

# Save it and open it
$file = "$env:USERPROFILE\Documents\LabHealth.html"
$page | Set-Content $file -Encoding UTF8
Invoke-Item $file
