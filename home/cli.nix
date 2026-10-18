{ pkgs, ... }:
{
  programs.bat.enable = true;
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
  };
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "vijethph";
        email = "47169453+vijethph@users.noreply.github.com";
      };
      init.defaultBranch = "main";
      pull.rebase = true;
    };
  };
  home.packages = with pkgs; [
    ripgrep
    fd
    eza
    jq
    yq-go
    htop
    tree
    curl
    wget
    unzip
    zip
    nano
  ];
}