function Set-OptionalServices {


    Write-Host ""
    Write-Host "==============================================="
    Write-Host "OPTIMIZANDO SERVICIOS"
    Write-Host "==============================================="
    Write-Host ""


    $Services = @(

        "DiagTrack",
        "dmwappushservice",
        "MapsBroker",
        "RetailDemo"

    )


    foreach($service in $Services){


        Write-Host "Procesando $service..." -ForegroundColor Cyan


        try{


            $svc = Get-Service $service -ErrorAction Stop


            if($svc.Status -eq "Running"){

                Stop-Service $service -Force

            }


            Set-Service `
            -Name $service `
            -StartupType Disabled


            Write-Host "    Deshabilitado" -ForegroundColor Green

            Write-Log "Servicio deshabilitado: $service"


        }
        catch{


            Write-Host "    No disponible" -ForegroundColor DarkYellow


        }


    }


}