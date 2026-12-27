$name = Read-Host "Who's coming back?"
$user = Get-ADUser -Filter 'Name -eq $name'

if ($user) {
    $user | Enable-ADAccount
    Write-Host "$name account is re-enabled."
} else {
    Write-Host "Can't find $name. Check the spelling."
}
