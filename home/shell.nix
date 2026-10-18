{ pkgs, config, lib, hasSecrets, ... }:
let
  sopsShell = lib.optionalString hasSecrets ''
    [ -r "${config.sops.secrets.shell_personal.path}" ] && . "${config.sops.secrets.shell_personal.path}"
  '';

  # Runs BEFORE version managers so that pyenv/nvm/SDKMAN win on PATH.
  earlyInit = ''
    # Linuxbrew (only if installed)
    [ -x /home/linuxbrew/.linuxbrew/bin/brew ] && eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
    # Rust (only if installed)
    [ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
  '';

  lateInit = sh: ''
    # rbenv (only if installed)
    [ -x "$HOME/.rbenv/bin/rbenv" ] && eval "$("$HOME/.rbenv/bin/rbenv" init - --no-rehash ${sh})"

    # mise (only if installed)
    [ -x "$HOME/.local/bin/mise" ] && eval "$("$HOME/.local/bin/mise" activate ${sh})"

    # Rootless Docker socket, only when it exists (rootful Docker keeps its default)
    if [ -n "$XDG_RUNTIME_DIR" ] && [ -S "$XDG_RUNTIME_DIR/docker.sock" ]; then
      export DOCKER_HOST="unix://$XDG_RUNTIME_DIR/docker.sock"
    fi

    ${sopsShell}
    [ -r "$HOME/.config/shell/local.sh" ] && . "$HOME/.config/shell/local.sh"
  '';
in
{
  home.shellAliases = {
    ll = "ls -la";
    ls = "ls --color=auto";
    grep = "grep --color=auto";
    cat = "bat";
  };
  home.sessionPath = [ "$HOME/.local/bin" ];

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
  };

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      size = 10000;
      save = 20000;
      ignoreDups = true;
      share = true;
    };
    oh-my-zsh = {
      enable = true;
      theme = "lukerandall";
      plugins = [
        "git"
        "sudo"
        "docker"
        "docker-compose"
        "npm"
        "pipenv"
        "terraform"
      ];
    };
    initContent = lib.mkMerge [
      (lib.mkOrder 550 ''
        [ -d "$HOME/.rbenv/completions" ] && fpath+=("$HOME/.rbenv/completions")
      '')
      (lib.mkOrder 800 earlyInit)
      (lib.mkOrder 1000 (lateInit "zsh"))
    ];
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
    historySize = 10000;
    historyFileSize = 20000;
    historyControl = [
      "ignoredups"
      "ignorespace"
    ];
    initExtra = lib.mkMerge [
      (lib.mkOrder 700 ''
        [ -x /usr/bin/dircolors ] && eval "$(dircolors -b)"
        PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
      '')
      (lib.mkOrder 800 earlyInit)
      (lib.mkOrder 1000 (lateInit "bash"))
    ];
  };

  home.file.".nanorc".text = ''
    set softwrap
  '';
}