{ pkgs, ... }: {
  fonts.fontconfig.enable = true;
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono nerd-fonts.fira-code nerd-fonts.meslo-lg
    nerd-fonts.hack nerd-fonts.symbols-only
    inter noto-fonts noto-fonts-color-emoji
  ];
}