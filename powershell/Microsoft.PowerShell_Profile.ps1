$aliasPath = Join-Path (Split-Path -Parent $PROFILE) "aliases.ps1"
. $aliasPath

oh-my-posh init pwsh --config "$env:USERPROFILE\oh-my-posh.json" | Invoke-Expression

# https://github.com/PowerShell/PSReadLine/issues/3159#issuecomment-1013506449
$onViModeChange = [scriptblock] {
  if ($args[0] -eq "Command") {
    # set the cursor to a blinking block
    Write-Host -NoNewline "`e[1 q"
  }
  else {
    # set the cursor to a blinking line
    Write-Host -NoNewline "`e[5 q"
  }
}

Set-PSReadLineOption -EditMode Vi
Set-PSReadLineOption -ViModeIndicator Script -ViModeChangeHandler $onViModeChange

Set-PSReadLineOption -HistoryNoDuplicates
Set-PSReadLineOption -HistorySearchCursorMovesToEnd
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -BellStyle None

Set-PSReadLineKeyHandler -Key "Ctrl+n" -Function NextHistory
Set-PSReadLineKeyHandler -Key "Ctrl+p" -Function PreviousHistory

Import-Module PSFzf

$env:FZF_DEFAULT_OPTS = "--height 40%  --layout=reverse --border --margin=1 --padding=1"
Set-PsFzfOption -PSReadlineChordProvider "Ctrl+f" -PSReadlineChordReverseHistory "Ctrl+r"
Set-PSReadLineKeyHandler -Key Tab -ScriptBlock { Invoke-FzfTabCompletion }

$env:EDITOR = $env:VISUAL = 'nvim'
