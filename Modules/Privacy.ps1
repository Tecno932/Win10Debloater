function Set-RegistryValue {

    param(
        [string]$Path,
        [string]$Name,
        [object]$Value,
        [string]$Description
    )

    Write-Host ""
    Write-Host "$Description..." -ForegroundColor Cyan

    try {

        if(!(Test-Path $Path)){
            New-Item -Path $Path -Force | Out-Null
        }

        Set-ItemProperty `
            -Path $Path `
            -Name $Name `
            -Value $Value `
            -Force

        Write-Host "    OK" -ForegroundColor Green
        Write-Log "$Description aplicado"

    }
    catch {

        Write-Host "    ERROR" -ForegroundColor Red
        Write-Log "$Description fallo"

    }

}



function Disable-WindowsPrivacy {

    Write-Host ""
    Write-Host "==============================================="
    Write-Host "CONFIGURANDO PRIVACIDAD"
    Write-Host "==============================================="
    Write-Host ""


    # Desactivar contenido sugerido en Inicio

    Set-RegistryValue `
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" `
    "SubscribedContent-338388Enabled" `
    0 `
    "Desactivando sugerencias del menu Inicio"


    # Desactivar contenido promocional

    Set-RegistryValue `
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" `
    "SubscribedContent-353694Enabled" `
    0 `
    "Desactivando promociones de Windows"


    # Desactivar recomendaciones en Configuracion

    Set-RegistryValue `
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" `
    "SubscribedContent-338393Enabled" `
    0 `
    "Desactivando recomendaciones"


    # Desactivar anuncios personalizados

    Set-RegistryValue `
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" `
    "Enabled" `
    0 `
    "Desactivando anuncios personalizados"



    # Desactivar experiencias personalizadas

    Set-RegistryValue `
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy" `
    "TailoredExperiencesWithDiagnosticDataEnabled" `
    0 `
    "Desactivando experiencias personalizadas"



    # Desactivar sugerencias de aplicaciones

    Set-RegistryValue `
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" `
    "SystemPaneSuggestionsEnabled" `
    0 `
    "Desactivando sugerencias del sistema"



    # Desactivar ejecución de apps en segundo plano

    Set-RegistryValue `
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" `
    "GlobalUserDisabled" `
    1 `
    "Desactivando aplicaciones en segundo plano"



    Write-Host ""
    Write-Host "Privacidad configurada." -ForegroundColor Green

}