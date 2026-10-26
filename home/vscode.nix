{
  config,
  dotfilesDir,
  host,
  ...
}:
let
  link = config.lib.file.mkOutOfStoreSymlink;
  repoDir = "${dotfilesDir}/home/vscode";
  settingsFile =
    if builtins.pathExists (./vscode + "/settings.${host}.json") then
      "settings.${host}.json"
    else
      "settings.json";
in
{
  assertions = [
    {
      assertion = builtins.pathExists (./vscode + "/${settingsFile}");
      message = "home/vscode/${settingsFile} is missing. Rename settings.<old-host>.json to settings.${host}.json.";
    }
    {
      assertion = builtins.pathExists ./vscode/keybindings.json;
      message = "home/vscode/keybindings.json is missing.";
    }
  ];

  home.file.".config/Code/User/settings.json".source = link "${repoDir}/${settingsFile}";
  home.file.".config/Code/User/keybindings.json".source = link "${repoDir}/keybindings.json";
}