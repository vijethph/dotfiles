{ pkgs, ... }:
{
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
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
    shellAliases = {
      ll = "ls -la";
      cat = "bat";
      androidstudio = "/home/vijeth/Android/android-studio/bin/studio.sh";
    };
    initContent = ''
      # ~/.zshrc additions

      export PYENV_ROOT="$HOME/.pyenv"
      [[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"

      export NVM_DIR="$HOME/.nvm"
      [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
      [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

      export CHROME_EXECUTABLE=/usr/bin/chromium
      export ANDROID_HOME=/home/vijeth/Android/SDK/
      export ANDROID_USER_HOME=/home/vijeth/Android/.android/
      export FPATH=~/.rbenv/completions:"$FPATH"
      export HADOOP_HOME=/usr/local/hadoop-3.3.6
      export HDFS_NAMENODE_USER="root"
      export HDFS_DATANODE_USER="root"
      export HDFS_SECONDARYNAMENODE_USER="root"
      export YARN_RESOURCEMANAGER_USER="root"
      export YARN_NODEMANAGER_USER="root"
      export PDSH_RCMD_TYPE=ssh
      export SPARK_HOME=/opt/spark

      export PATH=/home/vijeth/Android/android-studio/bin/:/home/vijeth/Android/flutter/bin/:$SPARK_HOME/bin:/usr/local/hadoop-3.3.6/bin:/usr/local/share/npm/bin:/home/vijeth/.local/bin:/usr/bin/:$PATH

      eval "$(~/.rbenv/bin/rbenv init - --no-rehash zsh)"

      # >>> conda initialize >>>
      # !! Contents within this block are managed by 'conda init' !!
      __conda_setup="$('/home/vijeth/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
      if [ $? -eq 0 ]; then
          eval "$__conda_setup"
      else
          if [ -f "/home/vijeth/anaconda3/etc/profile.d/conda.sh" ]; then
              . "/home/vijeth/anaconda3/etc/profile.d/conda.sh"
          else
              export PATH="/home/vijeth/anaconda3/bin:$PATH"
          fi
      fi
      unset __conda_setup
      # <<< conda initialize <<<


      [ -x "$HOME/.local/bin/mise" ] && eval "$("$HOME/.local/bin/mise" activate zsh)"

      #THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
      export SDKMAN_DIR="$HOME/.sdkman"
      [[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

      # opencode
      export PATH=/home/vijeth/.opencode/bin:$PATH

      eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"

    '';
    profileExtra = ''
      # your ~/.zprofile content

      export PATH="$PATH:/home/vijeth/.local/share/JetBrains/Toolbox/scripts"
    '';
  };
  programs.bash.enable = true; # generates ~/.bashrc / .bash_profile
  programs.bash.bashrcExtra = ''
    # extra bashrc lines
    if ! shopt -oq posix; then
    if [ -f /usr/share/bash-completion/bash_completion ]; then
        . /usr/share/bash-completion/bash_completion
    elif [ -f /etc/bash_completion ]; then
        . /etc/bash_completion
    fi
    fi
    [ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

    #THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
    export SDKMAN_DIR="$HOME/.sdkman"
    [[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
  '';
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };
}