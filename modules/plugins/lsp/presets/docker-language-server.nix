{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.docker-language-server;

  tool = mkVendorTool {package = pkgs.docker-language-server;};
in {
  options.vim.lsp.presets.docker-language-server = {
    enable = mkLspPresetEnableOption {
      option = "docker-language-server";
      display = "Docker";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.docker-language-server = {
        enable = true;
        cmd = [tool.command "start" "--stdio"];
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
