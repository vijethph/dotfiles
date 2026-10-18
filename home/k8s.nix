{ pkgs, lib, ... }:
{
  home.packages = with pkgs; [
    kubectl
    kubernetes-helm
    kind
    minikube
  ];

  programs.k9s.enable = true;

  programs.zsh.initContent = lib.mkOrder 1100 ''
    for t in kubectl minikube kind helm; do
      command -v "$t" >/dev/null 2>&1 && source <("$t" completion zsh)
    done
  '';
  programs.bash.initExtra = lib.mkOrder 1100 ''
    for t in kubectl minikube kind helm; do
      command -v "$t" >/dev/null 2>&1 && source <("$t" completion bash)
    done
  '';
}