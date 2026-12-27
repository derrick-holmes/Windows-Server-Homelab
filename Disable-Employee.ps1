$name = Read-Host "Who's leaving?"
$user = Get-ADUser -Filter 'Name -eq $name'

if ($user) {
    $user | Disable-ADAccount
    Write-Host "$name account is disabled."
} else {
    Write-Host "Can't find $name. Check the spelling."
}
