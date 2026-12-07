{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.helm-ls;
in {
  options.vim.lsp.presets.helm-ls = {
    enable = mkLspPresetEnableOption {
      option = "helm-ls";
      display = "Helm";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.helm-ls.meta.mainProgram];
      lsp.servers.helm-ls = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.helm-ls) "serve"];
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
