$password = Read-Host "Password for the fake users" -AsSecureString

New-ADOrganizationalUnit -Name "Employees" -Path "DC=holmes,DC=lab" -ProtectedFromAccidentalDeletion $false
$ou = "OU=Employees,DC=holmes,DC=lab"

$first = "James","Maria","Kevin","Tasha","Andre","Nicole","Brian","Keisha","Carlos","Emily"
$last  = "Carter","Nguyen","Lopez","Brooks","Miller"

foreach ($f in $first) {
    foreach ($l in $last) {
        $username = "$f.$l".ToLower()
        New-ADUser -Name "$f $l" -GivenName $f -Surname $l `
            -SamAccountName $username -UserPrincipalName "$username@holmes.lab" `
            -Path $ou -AccountPassword $password -Enabled $true
        Write-Host "Created $username"
    }
}

$count = (Get-ADUser -Filter * -SearchBase $ou).Count
Write-Host "Done. $count employees."
