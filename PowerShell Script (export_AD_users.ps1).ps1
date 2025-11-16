# AD Users and Groups Export Script
# Exports all Active Directory users and groups to CSV files

# Check if Active Directory module is available
if (-not (Get-Module -ListAvailable -Name ActiveDirectory)) {
    Write-Host "ActiveDirectory module not found. Please install RSAT tools." -ForegroundColor Red
    exit
}

Import-Module ActiveDirectory

# Export all users
Get-ADUser -Filter * -Properties DisplayName, SamAccountName, EmailAddress, Enabled |
    Select-Object DisplayName, SamAccountName, EmailAddress, Enabled |
    Export-Csv -Path "AD_Users.csv" -NoTypeInformation

Write-Host "All AD users exported to AD_Users.csv" -ForegroundColor Green

# Export all groups
Get-ADGroup -Filter * -Properties Name, GroupScope, Description |
    Select-Object Name, GroupScope, Description |
    Export-Csv -Path "AD_Groups.csv" -NoTypeInformation

Write-Host "All AD groups exported to AD_Groups.csv" -ForegroundColor Green