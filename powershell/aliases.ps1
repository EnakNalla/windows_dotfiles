# unix like commands for powershell

function unzip {
  param(
    [string]$zipFile,
    [string]$destination = $pwd
  )

  if (-not (Test-Path $zipFile)) {
    Write-Error "Zip file does not exist: $zipFile"
    return
  }

  if (-not (Test-Path $destination)) {
    Write-Host "Creating destination directory: $destination" -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $destination -Force | Out-Null
  }

  try {
    Write-Host "Unzipping $zipFile to $destination..." -ForegroundColor Cyan
    Expand-Archive -Path $zipFile -DestinationPath $destination -Force
    Write-Host "✓ Unzipped successfully" -ForegroundColor Green
  }
  catch {
    Write-Error "Failed to unzip: $($_.Exception.Message)"
  }
}

function grep {
  param(
    [string]$pattern,
    [string]$path
  )

  if (-not (Test-Path $path)) {
    Write-Error "File or directory does not exist: $path"
    return
  }

  if (-not $pattern) {
    Write-Error "Pattern cannot be empty"
    return
  }

  if (Test-Path $path -PathType Container) {
    Get-ChildItem -Path $path -Recurse | Select-String -Pattern $pattern | ForEach-Object {
      Write-Host "$($_.Line) in $($_.Path)" -ForegroundColor Cyan
    }
  }
  else {
    Select-String -Path $path -Pattern $pattern | ForEach-Object {
      Write-Host "$($_.Line) in $($_.Path)" -ForegroundColor Cyan
    }
  }
}

function which {
  param(
    [string]$command
  )

  Get-Command $command | Select-Object -ExpandProperty Definition
}

function export {
  param(
    [string]$name,
    [string]$value
  )

  Set-Item -Force -Path "Env:$name" -Value $value
}

function tail {
  param(
    [string]$path,
    [int]$lines = 10,
    [switch]$f
  )

  if (-not (Test-Path $path)) {
    Write-Error "File does not exist: $path"
    return
  }

  if ($f) {
    Get-Content -Path $path -Tail $lines | ForEach-Object {
      Write-Host $_ -ForegroundColor Cyan
    }

    Get-Content -Path $path -Wait -Tail 0 | ForEach-Object {
      Write-Host $_ -ForegroundColor Cyan
    }
  }
  else {
    Get-Content -Path $path -Tail $lines | ForEach-Object {
      Write-Host $_ -ForegroundColor Cyan
    }
  }
}

function mkcd {
  param(
    [string]$directory
  )

  if (-not $directory) {
    Write-Error "Directory name cannot be empty"
    return
  }

  New-Item -ItemType Directory -Path $directory -Force | Out-Null
  Set-Location -Path $directory
  Write-Host "Changed directory to: $directory" -ForegroundColor Green
}

function pkill {
  param(
    [string]$processName
  )

  if (-not $processName) {
    Write-Error "Process name cannot be empty"
    return
  }

  $processes = Get-Process -Name $processName -ErrorAction SilentlyContinue
  if ($null -eq $processes) {
    Write-Host "No processes found with name: $processName" -ForegroundColor Yellow
    return
  }

  $processes | ForEach-Object {
    $_ | Stop-Process -Force
    Write-Host "Killed process: $($_.Name) (ID: $($_.Id))" -ForegroundColor Green
  }
}

# kill the process running on a specific port
function killPort {
  param(
    [int]$port
  )

  if (-not $port) {
    Write-Error "Port number cannot be empty"
    return
  }

  $process = Get-NetTCPConnection -LocalPort $port -ErrorAction SilentlyContinue
  if ($null -eq $process) {
    Write-Host "No process found on port: $port" -ForegroundColor Yellow
    return
  }

  $process | ForEach-Object {
    Stop-Process -Id $_.OwningProcess -Force
    Write-Host "Killed process on port: $port (PID: $($_.OwningProcess))" -ForegroundColor Green
  }
}

function rm {
    param
    (
        [Paramater(Mandatory=$true, ValueFromPipeline=$true, Position=0)]
        [string[]]$path
    )

    proccess {
        foreach ($item in $path) {
            if (Test-Path $item) {
                Remove-Item -Recurse -Force -Path $item -ErrorAction SilentlyContinue
            }
        }
    }
}

function touch {
    param(
    [string]$filePath
    )

    New-Item -ItemType File -Path $filePath -Force | Out-Null
}

Set-Alias -Name c -Value clear
