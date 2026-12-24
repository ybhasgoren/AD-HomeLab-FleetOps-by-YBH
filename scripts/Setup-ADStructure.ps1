Import-Module ActiveDirectory

$domainDN = (Get-ADDomain).DistinguishedName
$rootOU = "OU=Company , $domainDN"

if(-not(Get-ADOrganizationalUnit -Filter "Name -eq 'Company'" -SearchBase $domainDN))
{
    New-ADOrganizationalUnit -Name "Company" -Path $domainDN
    Write-Host "CREATED OU: Company" -ForegroundColor Green
}
else{
    Write-Host "EXISTS OU: Company" -ForegroundColor DarkGray
}

$departments = @("IT", "HR", "Sales")
$extraOUs = @("Workstations", "Disabled")

foreach($ou in ($departments + $extraOUs)){
    if(-not (Get-ADOrganizationalUnit -Filter "Name -eq '$ou'" -SearchBase $rootOU)){
        New-ADOrganizationalUnit -Name $ou -Path $rootOU
        Write-Host "CREATED OU: $ou" -ForegroundColor Green
    }
}

foreach ($dept in $departments) {
    $groupName = "GRP_$dept"
    $ouPath = "OU=$dept,$rootOU"
    if(-not (Get-ADGroup -Filter "Name -eq '$groupName'")){
        New-ADGroup -Name $groupName -GroupScope Global -GroupCategory Security -Path $ouPath
        Write-Host "CREATED GROUP: $groupName" -ForegroundColor Cyan
    }
}
