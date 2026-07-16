Clear-Host

Import-Module "$PSScriptRoot\Modules\Logger.ps1" -Force

Write-Host ""
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "        Windows 10 Debloater v1.0"
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Este programa puede eliminar aplicaciones opcionales de Windows." -ForegroundColor Yellow
Write-Host ""
Write-Host "Acciones disponibles:"
Write-Host ""
Write-Host "  ✓ Eliminar aplicaciones preinstaladas"
Write-Host "  ✓ Generar registro (.log)"
Write-Host ""
Write-Host ""

Read-Host "Presione ENTER para comenzar"

Write-Log "Inicio del programa"

Write-Host ""
Write-Host "Cargando modulos..." -ForegroundColor Green

Start-Sleep 1

. "$PSScriptRoot\Modules\Apps.ps1"
. "$PSScriptRoot\Modules\Privacy.ps1"
. "$PSScriptRoot\Modules\ScheduledTasks.ps1"
. "$PSScriptRoot\Modules\Services.ps1"
. "$PSScriptRoot\Modules\OneDrive.ps1"
. "$PSScriptRoot\Modules\Restore.ps1"



Create-RestorePoint


Remove-BloatApps


Disable-WindowsPrivacy


Disable-DiagnosticTasks


Set-OptionalServices


Remove-OneDrive

Write-Host ""
Write-Host "==============================================="
Write-Host "Proceso terminado correctamente."
Write-Host "==============================================="

Write-Log "Proceso finalizado"

Read-Host "Presione ENTER para salir"