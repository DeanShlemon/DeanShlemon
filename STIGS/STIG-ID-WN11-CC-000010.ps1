<#
.SYNOPSIS
    This PowerShell script disables the display of slide shows on the Windows lock screen.

.NOTES
    Author          : Dean Shlemon
    LinkedIn        : linkedin.com/in/dean-shlemon-266a49238
    GitHub          : github.com/DeanShlemon
    Date Created    : 2026-12-30
    Last Modified   : 2026-12-31
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000010
    Documentation   : https://stigaview.com/products/win11/v2r11/WN11-CC-000010/

.TESTED ON
    Date(s) Tested  : 2026-12-31
    Tested By       : Dean Shlemon
    Systems Tested  : Windows 11 Pro
    PowerShell Ver. : 5.1

.USAGE
    Run as Administrator.
    Example syntax:
    PS C:\> .\STIG-ID-WN11-CC-000010.ps1
#>

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization"

# Create the registry key if it does not exist
if (-not (Test-Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Disable lock screen slide shows
New-ItemProperty -Path $RegistryPath -Name "NoLockScreenSlideshow" -Value 1 -PropertyType DWord -Force
