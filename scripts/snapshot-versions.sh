#!/usr/bin/env bash
{ echo "# Tool versions ($(date -I))"
  echo "## SDKMAN";  source ~/.sdkman/bin/sdkman-init.sh; sdk current
  echo "## nvm";     source ~/.nvm/nvm.sh; nvm ls --no-colors
  echo "## pyenv";   pyenv versions
} > ~/dotfiles/versions.md