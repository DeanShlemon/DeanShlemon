 <#
.SYNOPSIS
    This PowerShell script ensures that the maximum size of the Windows Application event log is at least 32768 KB (32 MB).

.NOTES
    Author          : Dean Shlemon
    LinkedIn        : linkedin.com/in/dean-shlemon-266a49238
    GitHub          : github.com/DeanShlemon
    Date Created    : 2024-09-09
    Last Modified   : 2024-09-09
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN10-AU-000500

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\STIG-ID-WN10-AU-000500.ps1 
#>

# YOUR CODE GOES HERE

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application"

# Create the registry key if it does not exist
New-Item -Path $RegistryPath -Force | Out-Null

# Set the maximum Application event log size
New-ItemProperty -Path $RegistryPath -Name "MaxSize" -Value 32768 -PropertyType DWord -Force 
