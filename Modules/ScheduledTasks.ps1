function Disable-DiagnosticTasks {

    Write-Host ""
    Write-Host "==============================================="
    Write-Host "DESACTIVANDO TAREAS DE DIAGNOSTICO"
    Write-Host "==============================================="
    Write-Host ""


    $Tasks = @(

        "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser",
        "\Microsoft\Windows\Application Experience\ProgramDataUpdater",
        "\Microsoft\Windows\Application Experience\StartupAppTask",

        "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator",
        "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip",

        "\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector"

    )


    foreach($task in $Tasks){

        Write-Host "Procesando $task..." -ForegroundColor Cyan

        try{

            Disable-ScheduledTask `
            -TaskPath ($task.Substring(0,$task.LastIndexOf("\")+1)) `
            -TaskName ($task.Split("\")[-1]) `
            -ErrorAction Stop


            Write-Host "    OK" -ForegroundColor Green
            Write-Log "Tarea deshabilitada: $task"

        }
        catch{

            Write-Host "    No encontrada" -ForegroundColor DarkYellow

        }

    }

}