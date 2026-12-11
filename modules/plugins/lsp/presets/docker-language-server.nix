{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.docker-language-server;
in {
  options.vim.lsp.presets.docker-language-server = {
    enable = mkLspPresetEnableOption {
      option = "docker-language-server";
      display = "Docker";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.docker-language-server.meta.mainProgram];
      lsp.servers.docker-language-server = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.docker-language-server) "start" "--stdio"];
        root_markers = [
          ".git"
          "Dockerfile"
          "docker-compose.yaml"
          "docker-compose.yml"
          "compose.yaml"
          "compose.yml"
          "docker-bake.json"
          "docker-bake.hcl"
        ];
      };
    };
  };
}
