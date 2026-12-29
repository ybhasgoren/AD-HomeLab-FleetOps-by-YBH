param (
    [Parameter(Mandatory = $true)]
    [string]$Username
)

Import-Module ActiveDirectory

$user = Get-ADUser -Filter "SamAccountName -eq '$Username'"
if (-not $user) {
    Write-Host "ERROR: User '$Username' not found in Active Directory." -ForegroundColor Red
    return
}

Disable-ADAccount -Identity $user.SamAccountName

$groups = Get-ADPrincipalGroupMembership -Identity $user.SamAccountName | Where-Object { $_.Name -ne "Domain Users" }
foreach ($grp in $groups) {
    Remove-ADGroupMember -Identity $grp.DistinguishedName -Members $user.SamAccountName -Confirm:$false
}

$stamp = Get-Date -Format "yyyy-MM-dd"
Set-ADUser -Identity $user.SamAccountName -Description "Offboarded on $stamp"

$disabledOU = "OU=Disabled,OU=Company,$((Get-ADDomain).DistinguishedName)"
Move-ADObject -Identity $user.DistinguishedName -TargetPath $disabledOU

Write-Host "OFFBOARDED: '$Username' disabled, stripped of groups, and moved to OU=Disabled." -ForegroundColor Yellow