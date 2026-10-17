{ pkgs, ... }:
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
}