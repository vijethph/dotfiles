{
  pkgs,
  config,
  inputs,
  ...
}:
let
  repo = "${config.home.homeDirectory}/dotfiles/agents";
  link = config.lib.file.mkOutOfStoreSymlink;
in
{
  imports = [ inputs.omp.homeManagerModules.default ];
  programs.omp = {
    enable = true;
    settings.startup.quiet = true;
  }; # declarative settings

  home.packages = with pkgs; [
    claude-code
    opencode
  ];

  home.file.".claude/CLAUDE.md".source = link "${repo}/claude/CLAUDE.md";
  home.file.".claude/settings.json".source = link "${repo}/claude/settings.json";
  home.file.".claude/skills".source = link "${repo}/claude/skills";
  xdg.configFile."opencode".source = link "${repo}/opencode";
  home.file.".omp/agent/models.yml".source = link "${repo}/omp/models.yml";
  home.file.".pi/agent/settings.json".source = link "${repo}/pi/settings.json";
}