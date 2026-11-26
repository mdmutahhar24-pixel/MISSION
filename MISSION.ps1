Clear-Host

$Host.UI.RawUI.WindowTitle = "MISSION - Ship Terminal"

$status = [ordered]@{
    comms = @{
        name = "Communications"
        status = "ACTIVE"
        color = "Green"
    }
    security = @{
        name = "Security Systems"
        status = "ACTIVE"
        color = "Green"
    }
    power = @{
        name = "Power"
        status = 100
        color = "Green"
    }
}
$gameOver = $false

function Get-Status {

    Write-Host "Ship Terminal" -ForegroundColor DarkCyan

    Write-Host ""

    foreach ($stat in $status.GetEnumerator()) {
        $name = $stat.Value.name
        $objStat = $stat.Value.status
        $color = $stat.Value.color
        Write-Host "$name : $objStat" -ForegroundColor $color
        Write-Host ""
    }
}

while (-not $gameOver) {
    $command = Read-Host "terminal >>"

    $splitCommands = $command.Split(" ")

    switch ($splitCommands[0]) {
        "-status" {
            Get-Status
        }
        "-clear" {
            Clear-Host
        }
    }

    Start-Sleep -Milliseconds 50
}