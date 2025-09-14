$scoopPkgs = @(
    "git"
    "gh" # gh cli
    "oh-my-posh"

    # cmdline tools
    "ripgrep"
    "fzf"
    "fd"

    # c++
    "cmake"
    "conan"

    "komorebi"
    "whkd"

    # apps
    "zed-nightly" # vscode-like editor with great vim
    "librewolf"
    "powertoys"

    "JetBrainsMono-NF-Mono"
)

$wingetPkgs = @(
    "Microsoft.VisualStudio.2022.Community"
)

$pwshModules = @(
    "PSReadline"
    "PSFzf"
    "Terminal-Icons"
)

# install scoop
if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) {
    Write-Host "Installing scoop..."
    Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
    Invoke-RestMethod -Uri get.scoop.sh | Invoke-Expression
}

if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) {
    Write-Error "Failed to install scoop"
    Exit 1
}

scoop bucket add extras
scoop bucket add main
scoop bucket add versions
scoop bucket add nerd-fonts

# install/update scoop packages
foreach ($pkg in $scoopPkgs) {
    if (scoop list $pkg) {
        scoop update $pkg
    } else {
        scoop install $pkg
    }
}

# install/update winget packages
foreach ($pkg in $wingetPkgs) {
    winget install $pkg
}

foreach ($module in $pwshModules) {
    Install-Module -Name $module -Repository PSGallery -Scope CurrentUser -Force
}

komorebic.exe enable-autostart --whkd --bar

Write-Host "Install complete." -ForegroundColor Green
