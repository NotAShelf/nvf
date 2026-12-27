{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.yaml-language-server;

  tool = mkVendorTool {package = pkgs.yaml-language-server;};
in {
  options.vim.lsp.presets.yaml-language-server = {
    enable = mkLspPresetEnableOption {
      option = "yaml-language-server";
      display = "YAML";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.yaml-language-server = {
        enable = true;
        cmd = [tool.command "--stdio"];
        root_markers = [".git"];
        settings = {
          # https://github.com/redhat-developer/vscode-redhat-telemetry#how-to-disable-telemetry-reporting
          redhat = {
            telemetry = {
              enabled = false;
            };
          };
        };
      };
    };
  };
}
