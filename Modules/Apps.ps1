function Remove-App {

    param(
        [string]$Name,
        [string]$Title
    )

    Write-Host ""

    Write-Host "Eliminando $Title..." -ForegroundColor Cyan

    $pkg = Get-AppxPackage "*$Name*" -ErrorAction SilentlyContinue

    if($pkg){

        Get-AppxPackage "*$Name*" | Remove-AppxPackage -ErrorAction SilentlyContinue

        Get-AppxPackage -AllUsers "*$Name*" | Remove-AppxPackage -ErrorAction SilentlyContinue

        Get-AppxProvisionedPackage -Online |
            Where-Object {$_.DisplayName -like "*$Name*"} |
            Remove-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue

        Write-Host "    OK" -ForegroundColor Green

        Write-Log "$Title eliminado"

    }

    else{

        Write-Host "    No instalado" -ForegroundColor DarkYellow

        Write-Log "$Title no estaba instalado"

    }

}

function Remove-BloatApps {

    Write-Host ""
    Write-Host "==============================================="
    Write-Host "ELIMINANDO APLICACIONES"
    Write-Host "==============================================="
    Write-Host ""

    Remove-App "Microsoft.Copilot" "Copilot"

    Remove-App "Microsoft.YourPhone" "Enlace Movil"

    Remove-App "Clipchamp" "Clipchamp"

    Remove-App "MicrosoftTeams" "Microsoft Teams"

    Remove-App "Microsoft.BingNews" "Microsoft News"

    Remove-App "Microsoft.GetHelp" "Obtener ayuda"

    Remove-App "Microsoft.GetStarted" "Introduccion"

    Remove-App "Microsoft.OfficeHub" "Office Hub"

    Remove-App "Microsoft.People" "Contactos"

    Remove-App "Microsoft.MicrosoftSolitaireCollection" "Solitario"

    Remove-App "Microsoft.MixedReality.Portal" "Mixed Reality"

    Remove-App "Microsoft.SkypeApp" "Skype"

    Remove-App "Microsoft.WindowsMaps" "Mapas"

    Remove-App "Microsoft.Print3D" "Print 3D"

    Remove-App "Microsoft.Microsoft3DViewer" "3D Viewer"

    Remove-App "Microsoft.ZuneMusic" "Groove Music"

    Remove-App "Microsoft.ZuneVideo" "Peliculas y TV"

}