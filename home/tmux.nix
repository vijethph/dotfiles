{ pkgs, lib, ... }:
let
  autostart = ''
    if [ -z "$TMUX" ] && [ -z "$NO_TMUX" ] \
       && [ -t 0 ] && [ -t 1 ] \
       && [ "$TERM_PROGRAM" != "vscode" ] \
       && [ "$TERMINAL_EMULATOR" != "JetBrains-JediTerm" ] \
       && command -v tmux >/dev/null 2>&1; then
      exec tmux new-session -A -s main
    fi
  '';
in
{
  programs.tmux = {
    enable = true;
    extraConfig =
      builtins.readFile ./tmux/tmux.conf
      + ''
        set -g @continuum-restore 'on'
        run-shell ${pkgs.tmuxPlugins.resurrect.rtp}
        run-shell ${pkgs.tmuxPlugins.continuum.rtp}
      '';
  };

  programs.zsh.initContent = lib.mkOrder 1200 autostart;
  programs.bash.initExtra = lib.mkOrder 1200 autostart;
}