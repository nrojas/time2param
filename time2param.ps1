function Convert-TimeToMinutes {
    param (
        [Parameter(Mandatory=$true)]
        [string]$TimeString  # Formato esperado: "HH:mm"
    )

    try {
        $time = [datetime]::ParseExact($TimeString, "HH:mm", $null)
        $minutes = ($time.Hour * 60) + $time.Minute
        Write-Output "La hora '$TimeString' equivale a $minutes minutos desde la medianoche. Este valor ha sido copiado al portapapeles."
        Set-clipboard -value $minutes
        return $minutes
    } catch {
        Write-Error "Formato inválido. Usa 'HH:mm', por ejemplo '14:30'."
    }
}

$hora = Read-Host "Ingrese la hora en formato HH:mm"
Convert-TimeToMinutes($hora)
