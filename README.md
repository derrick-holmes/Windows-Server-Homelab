# Windows Server Homelab

A Windows Server 2025 domain I'm building at home to practice system administration.

# What I've set up
- Windows Server 2025 virtual machine in VirtualBox
- Static IP address and DNS
- Active Directory domain (holmes.lab)

# Scripts
- New-Employees.ps1: creates 50 test users in their own OU
- Disable-Employee.ps1: looks up an employee and disables their account
- Enable-Employee.ps1: looks up an employee and turns their account back on

# What I ran into
- User creation failed because I was signed in without the right permissions. I switched to the domain admin account and ran it again.
- My first disable script said it worked even when the person didn't exist, so I added a check.
- Join a Windows 11 computer to the domain

# Next
- Group Policy
- Backup and restore
