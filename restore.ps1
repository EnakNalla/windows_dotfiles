$win = Join-Path $PSScriptRoot "windows.ps1"
$apps = Join-Path $PSScriptRoot  "apps.ps1"
$symlink = Join-Path $PSScriptRoot "symlink.ps1"

. $win
. $apps
. $symlink
