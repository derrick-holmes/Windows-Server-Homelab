$path = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon"
Set-ItemProperty $path -Name AutoAdminLogon -Value "0"
Remove-ItemProperty $path -Name DefaultPassword -ErrorAction SilentlyContinue
Disable-ADAccount vboxuser
