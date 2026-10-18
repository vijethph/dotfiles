{ pkgs, lib, ... }:
let
  nvmInit = ''
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
    [ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"
  '';

  pyenvInit = ''
    export PYENV_ROOT="$HOME/.pyenv"
    [ -d "$PYENV_ROOT/bin" ] && export PATH="$PYENV_ROOT/bin:$PATH"
    command -v pyenv >/dev/null 2>&1 && eval "$(pyenv init -)"
  '';

  sdkmanInit = ''
    export SDKMAN_DIR="$HOME/.sdkman"
    [[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"
  '';
in
{
  home.packages = with pkgs; [
    pyenv
    uv
    ruff
  ];

  home.activation.bootstrapVersionManagers = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    export PATH=${
      lib.makeBinPath (
        with pkgs;
        [
          curl
          git
          zip
          unzip
          gnused
          gawk
          gnugrep
          gnutar
          gzip
          findutils
          coreutils
          bash
        ]
      )
    }:$PATH

    if [ ! -d "$HOME/.sdkman" ]; then
      run bash -c 'curl -fsS "https://get.sdkman.io?rcupdate=false" | bash' \
        || echo "warning: SDKMAN install failed (offline?)"
    fi
    if [ ! -d "$HOME/.nvm" ]; then
      run git clone --depth 1 https://github.com/nvm-sh/nvm "$HOME/.nvm" \
        || echo "warning: nvm clone failed (offline?)"
    fi
  '';

  programs.zsh.initContent = lib.mkMerge [
    (lib.mkOrder 900 (nvmInit + pyenvInit))
    (lib.mkOrder 1500 sdkmanInit)
  ];

  programs.bash.initExtra = lib.mkMerge [
    (lib.mkOrder 900 (nvmInit + pyenvInit))
    (lib.mkOrder 1500 sdkmanInit)
  ];

  xdg.configFile."ruff/ruff.toml".text = ''
    line-length = 120

    [lint]
    select = ["E", "F", "I", "UP", "B"]
  '';

  xdg.configFile."uv/uv.toml".text = ''
    python-preference = "managed"
  '';
}