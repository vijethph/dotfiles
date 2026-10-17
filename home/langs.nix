{ pkgs, lib, ... }:
{
  home.packages = with pkgs; [
    pyenv
    uv
    ruff
  ];
  home.activation.bootstrapVersionManagers = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    export PATH=${
      lib.makeBinPath [
        pkgs.curl
        pkgs.git
        pkgs.zip
        pkgs.unzip
        pkgs.bash
        pkgs.coreutils
      ]
    }:$PATH
    [ -d "$HOME/.sdkman" ] || run bash -c 'curl -fsS "https://get.sdkman.io?rcupdate=false" | bash' || true
    [ -d "$HOME/.nvm" ]    || run git clone --depth 1 https://github.com/nvm-sh/nvm "$HOME/.nvm" || true
  '';
  programs.bash.initExtra = ''
    export SDKMAN_DIR="$HOME/.sdkman"; [ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ] && . "$SDKMAN_DIR/bin/sdkman-init.sh"
    export NVM_DIR="$HOME/.nvm"; [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
    command -v pyenv >/dev/null && eval "$(pyenv init -)"
  '';
  programs.zsh.initContent = ''
    export SDKMAN_DIR="$HOME/.sdkman"; [ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ] && . "$SDKMAN_DIR/bin/sdkman-init.sh"
    eval "$(pyenv init -)"
  '';
  xdg.configFile."ruff/ruff.toml".text = ''
    line-length = 100
    [lint]
    select = ["E", "F", "I", "UP", "B"]
  '';
  xdg.configFile."uv/uv.toml".text = ''
    python-preference = "managed"
  '';
}