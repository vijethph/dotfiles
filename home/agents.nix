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

  home.file.".claude/CLAUDE.md".source = link "${repo}/agents/claude/CLAUDE.md";
  home.file.".claude/settings.json".source = link "${repo}/agents/claude/settings.json";
  home.file.".claude/skills".source = link "${repo}/agents/claude/skills";
  xdg.configFile."opencode".source = link "${repo}/agents/opencode";
  home.file.".omp/agent/models.yml".source = link "${repo}/agents/omp/models.yml";
  home.file.".omp/agent/config.yml".source = link "${repo}/agents/omp/config.yml";
  home.file.".pi/agent/settings.json".source = link "${repo}/agents/pi/settings.json";
}