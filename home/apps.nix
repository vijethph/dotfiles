{ pkgs, ... }:
{
  home.packages = with pkgs; [
    obsidian
    vlc
  ];

  programs.librewolf = {
    enable = true;
    settings = { "privacy.resistFingerprinting" = true; };
  };
}