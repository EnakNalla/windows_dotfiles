$dotfiles = "$env:USERPROFILE\.dotfiles"

$aliasPath = Join-Path (Split-Path -Parent $PROFILE) "aliases.ps1"

$links = @{
    "$dotfiles\komorebi\komorebi.json" = "$env:USERPROFILE\komorebi.json";
    "$dotfiles\komorebi\komorebi.bar.json" = "$env:USERPROFILE\komorebi.bar.json";
    "$dotfiles\komorebi\applications.json" = "$env:USERPROFILE\applications.json";
    "$dotfiles\komorebi\whkdrc" = "$env:USERPROFILE\.config\whkdrc";

    "$dotfiles\powershell\aliases.ps1" = $aliasPath;
    "$dotfiles\powershell\Microsoft.PowerShell_profile.ps1" = $PROFILE;

    "$dotfiles\zed\settings.json" = "$env:APPDATA\zed\settings.json";
    "$dotfiles\zed\keymap.json" = "$env:APPDATA\zed\keymap.json";

    "$dotfiles\windowsterminal\settings.json" = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json";

    "$dotfiles\oh-my-posh.json" = "$env:USERPROFILE\oh-my-posh.json"
}

Write-Host "Setting symlinks..."

foreach ($source in $links.keys) {
    $dest = $links[$source]
    $dir = Split-Path -Parent -Path $dest

    if (-not (Test-Path $dir)) {
        Write-Host "Creating directory $dir"
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }

    if (Test-Path $dest) {
        Remove-Item -Path $dest -Force
    }

    try {
       New-Item -ItemType SymbolicLink -Path $dest -Target $source -Force | Out-Null
       Write-Host "Linked $source to $dest" -ForeGroundColor Green
    } catch {
        Write-Error "Failed to link $source to $dest. Error: $_"
        Exit 1
    }
}

Write-Host "Symlinks set" -ForeGroundColor Green
