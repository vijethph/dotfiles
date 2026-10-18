{ pkgs, user, ... }:
{
  home.username = "vijeth";
  home.homeDirectory = "/home/vijeth";
  home.stateVersion = "26.05";
  programs.home-manager.enable = true;
  targets.genericLinux.enable = true;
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