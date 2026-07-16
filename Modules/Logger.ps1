$Global:LogFile = "$PSScriptRoot\..\Logs\Debloat_$((Get-Date).ToString('yyyy-MM-dd_HH-mm-ss')).log"

function Write-Log {

    param(
        [string]$Message
    )

    $time = Get-Date -Format "HH:mm:ss"

    Add-Content $Global:LogFile "[$time] $Message"

}