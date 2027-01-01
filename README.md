# Windows Server Homelab

A Windows Server 2025 domain I'm building at home to practice system administration.

## What I've set up
- Windows Server 2025 and Windows 11 Enterprise virtual machines in VirtualBox
- Virtual network with a static IP address for the server
- Active Directory domain (holmes.lab) with DNS
- Windows 11 computer joined to the domain
- Group Policy that blocks Control Panel and Settings for employees
- AD Recycle Bin, tested by deleting and restoring a user

## Scripts
- **New-Employees.ps1** creates 50 test users in their own OU
- **Disable-Employee.ps1** looks up an employee and disables their account
- **Enable-Employee.ps1** looks up an employee and turns their account back on
- **Disable-AutoLogon.ps1** turns off automatic sign-in left over from setup, removes any saved password and disables the extra account

## What I ran into
- User creation failed because I was signed in without the right permissions. I switched to the domain admin account and ran it again.
- My first disable script said it worked even when the person didn't exist, so I added a check.
- The Windows 11 clock was about 8 minutes behind, so I fixed it before joining the domain, since logins can fail when clocks don't match.
- A deleted user could still sign in to a computer he'd used before, but couldn't reach the server. That showed me why offboarding takes more than removing an account.
- The server was signing itself in with an account left over from setup. I turned that off and disabled the account.
  

## Domain Controller Health Report

`Get-LabHealth.ps1` checks a domain controller and builds an HTML report
showing uptime, key services (AD DS, DNS, Netlogon), disk space, locked-out
accounts and the domain lockout limit.

I tested it by setting a 5-attempt lockout policy, locking out a test account
from a domain-joined Windows 11 VM, confirming the report caught it, and then
unlocking the account with PowerShell.

![Health report](Lab%20Health%201.png)

## Next
- Server backup and restore
