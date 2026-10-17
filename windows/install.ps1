winget install Microsoft.WindowsTerminal JanDeDobbeleer.OhMyPosh Microsoft.VisualStudioCode Tailscale.Tailscale Syncthing.Syncthing
oh-my-posh font install FiraCode
$dst = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
Copy-Item "$PSScriptRoot\terminal-settings.json" $dst -Force
New-Item -ItemType SymbolicLink -Force -Path $PROFILE -Target "$PSScriptRoot\Microsoft.PowerShell_profile.ps1"
Copy-Item "$PSScriptRoot\theme.omp.json" "$HOME\.oh-my-posh.json" -Force