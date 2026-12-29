param (
    [string]$CsvPath = ".\employees.csv"
)

Import-Module ActiveDirectory

$domain      = Get-ADDomain
$domainDN    = $domain.DistinguishedName
$domainDns   = $domain.DNSRoot
$defaultPass = ConvertTo-SecureString "Welcome2026!" -AsPlainText -Force

if (-not (Test-Path $CsvPath)) {
    Write-Host "ERROR: CSV not found at $CsvPath" -ForegroundColor Red
    return
}

$employees = Import-Csv -Path $CsvPath

foreach ($emp in $employees) {
    if (Get-ADUser -Filter "SamAccountName -eq '$($emp.Username)'") {
        Write-Host "SKIPPED (exists): $($emp.Username)" -ForegroundColor DarkGray
        continue
    }

    $ouPath = "OU=$($emp.Department),OU=Company,$domainDN"

    $userParams = @{
        Name                  = "$($emp.FirstName) $($emp.LastName)"
        GivenName             = $emp.FirstName
        Surname               = $emp.LastName
        SamAccountName        = $emp.Username
        UserPrincipalName     = "$($emp.Username)@$domainDns"
        Title                 = $emp.Title
        Department            = $emp.Department
        Path                  = $ouPath
        AccountPassword       = $defaultPass
        Enabled               = $true
        ChangePasswordAtLogon = $true
    }

    New-ADUser @userParams

    $groupName = "GRP_$($emp.Department)"
    Add-ADGroupMember -Identity $groupName -Members $emp.Username
    Write-Host "CREATED: $($emp.Username) -> OU=$($emp.Department) | Group=$groupName" -ForegroundColor Green
}