function Remove-OneDrive {


    Write-Host ""
    Write-Host "==============================================="
    Write-Host "ONEDRIVE"
    Write-Host "==============================================="
    Write-Host ""


    $answer = Read-Host "Desea eliminar OneDrive? (S/N)"


    if($answer -ne "S"){

        Write-Host "Saltando OneDrive."
        return

    }


    Write-Host "Eliminando OneDrive..." -ForegroundColor Cyan


    try{


        taskkill /f /im OneDrive.exe 2>$null


        if(Test-Path "$env:SystemRoot\System32\OneDriveSetup.exe"){

            Start-Process `
            "$env:SystemRoot\System32\OneDriveSetup.exe" `
            "/uninstall" `
            -Wait

        }


        Write-Host "    OK" -ForegroundColor Green

        Write-Log "OneDrive eliminado"


    }
    catch{


        Write-Host "    Error eliminando OneDrive" -ForegroundColor Red

    }

}