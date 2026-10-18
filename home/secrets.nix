{ config, lib, pkgs, inputs, hasSecrets, ... }:
{
  imports = [ inputs.sops-nix.homeManagerModules.sops ];

  config = lib.mkMerge [
    { home.packages = with pkgs; [ sops age ]; }

    (lib.mkIf hasSecrets {
      sops = {
        age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
        defaultSopsFile = ../secrets/secrets.yaml;

        # Each name must match a top-level key in secrets.yaml.
        secrets = {
          github_token = { };
          shell_personal = { };
          ssh_config_personal = { };
          git_local = { };
        };
      };

      home.file.".ssh/config.d/personal".source =
        config.lib.file.mkOutOfStoreSymlink config.sops.secrets.ssh_config_personal.path;

      programs.git.includes = [ { path = config.sops.secrets.git_local.path; } ];
    })
  ];
}