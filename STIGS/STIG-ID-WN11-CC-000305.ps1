<#
.SYNOPSIS
    This PowerShell script disables the indexing of encrypted files.

.NOTES
    Author          : Dean Shlemon
    LinkedIn        : linkedin.com/in/dean-shlemon-266a49238
    GitHub          : github.com/DeanShlemon
    Date Created    : 2026-12-30
    Last Modified   : 2026-12-31
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000305
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-CC-000305/

.TESTED ON
    Date(s) Tested  : 2026-12-31
    Tested By       : Dean Shlemon
    Systems Tested  : Windows 11 Pro
    PowerShell Ver. : 5.1

.USAGE
    Run as Administrator.
    Example syntax:
    PS C:\> .\STIG-ID-WN11-CC-000305.ps1
#>

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search"

# Create the registry key if it does not exist
if (-not (Test-Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Disable indexing of encrypted files
New-ItemProperty -Path $RegistryPath -Name "AllowIndexingEncryptedStoresOrItems" -Value 0 -PropertyType DWord -Force
