{ lib, dotfilesDir, pkgs, user, ... }:
{
  home.username = "vijeth";
  home.homeDirectory = "/home/vijeth";
  home.stateVersion = "26.05";
  programs.home-manager.enable = true;
  targets.genericLinux.enable = true;
  home.activation.checkDotfilesDir = lib.hm.dag.entryBefore [ "linkGeneration" ] ''
    if [ ! -f "${dotfilesDir}/flake.nix" ]; then
      echo "ERROR: dotfilesDir '${dotfilesDir}' has no flake.nix; out-of-store symlinks would dangle." >&2
      exit 1
    fi
  '';
  imports = [
    ./secrets.nix
    ./shell.nix
    ./tmux.nix
    ./fonts.nix
    ./vscode.nix
    ./agents.nix
    ./services.nix
    ./langs.nix
    ./k8s.nix
    ./cli.nix
    ./ssh.nix
    ./apps.nix
  ];
}