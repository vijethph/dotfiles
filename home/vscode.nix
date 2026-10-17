{ config, dotfilesDir, host, ... }:
let
  link = config.lib.file.mkOutOfStoreSymlink;
  v = "${dotfilesDir}/home/vscode";
in {
  home.file.".config/Code/User/settings.json".source    = link "${v}/settings.${host}.json";
  home.file.".config/Code/User/keybindings.json".source = link "${v}/keybindings.json";
}