{ pkgs, ... }:
{
  home.packages = with pkgs; [
    obsidian
    vlc
    vscode
  ];

  programs.librewolf = {
    enable = true;
    settings = { "privacy.resistFingerprinting" = true; };
  };
}