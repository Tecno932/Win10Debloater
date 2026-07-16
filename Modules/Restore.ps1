function Create-RestorePoint {


    Write-Host ""
    Write-Host "Creando punto de restauracion..." -ForegroundColor Cyan


    try{


        Enable-ComputerRestore -Drive "C:\"


        Checkpoint-Computer `
        -Description "Antes de Win10Debloater" `
        -RestorePointType MODIFY_SETTINGS


        Write-Host "    Punto creado" -ForegroundColor Green

        Write-Log "Punto de restauracion creado"


    }
    catch{


        Write-Host "    No se pudo crear" -ForegroundColor DarkYellow

    }

}