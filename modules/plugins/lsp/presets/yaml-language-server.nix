{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.yaml-language-server;
in {
  options.vim.lsp.presets.yaml-language-server = {
    enable = mkLspPresetEnableOption {
      option = "yaml-language-server";
      display = "YAML";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.yaml-language-server.meta.mainProgram];
      lsp.servers.yaml-language-server = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.yaml-language-server) "--stdio"];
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
