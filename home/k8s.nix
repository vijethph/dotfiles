{ pkgs, ... }:
{
  home.packages = with pkgs; [
    kubectl
    kubernetes-helm
    kind
  ];
  programs.k9s.enable = true;
}