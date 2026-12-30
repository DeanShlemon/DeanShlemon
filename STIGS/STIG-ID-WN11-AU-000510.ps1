<#
.SYNOPSIS
    This PowerShell script ensures that the maximum size of the Windows System event log is at least 32768 KB (32 MB).

.NOTES
    Author          : Dean Shlemon
    LinkedIn        : linkedin.com/in/dean-shlemon-266a49238
    GitHub          : github.com/DeanShlemon
    Date Created    : 2026-12-30
    Last Modified   : 2026-12-30
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AU-000510
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-AU-000510/

.TESTED ON
    Date(s) Tested  : 2026-12-30
    Tested By       : Dean Shlemon
    Systems Tested  : Windows 11 Pro
    PowerShell Ver. : 5.1

.USAGE
    Run as Administrator.
    Example syntax:
    PS C:\> .\STIG-ID-WN11-AU-000510.ps1
#>

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\System"

# Create the registry key if it does not exist
if (-not (Test-Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Set the maximum System event log size
$CurrentSize = Get-ItemPropertyValue -Path $RegistryPath -Name "MaxSize" -ErrorAction SilentlyContinue

if ($null -eq $CurrentSize -or $CurrentSize -lt 32768) {
    New-ItemProperty -Path $RegistryPath -Name "MaxSize" -Value 32768 -PropertyType DWord -Force
}
