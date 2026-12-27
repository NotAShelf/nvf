{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.helm-ls;

  tool = mkVendorTool {package = pkgs.helm-ls;};
in {
  options.vim.lsp.presets.helm-ls = {
    enable = mkLspPresetEnableOption {
      option = "helm-ls";
      display = "Helm";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.helm-ls = {
        enable = true;
        cmd = [tool.command "serve"];
        root_markers = [".git" "Chart.yaml"];
        capabilities = {
          didChangeWatchedFiles = {
            dynamicRegistration = true;
          };
        };
      };
    };
  };
}
