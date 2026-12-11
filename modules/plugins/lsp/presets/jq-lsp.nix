{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.jq-lsp;
in {
  options.vim.lsp.presets.jq-lsp = {
    enable = mkLspPresetEnableOption {
      option = "jq-lsp";
      display = "JQ";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.jq-lsp.meta.mainProgram];
      lsp.servers.jq-lsp = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.jq-lsp)];
        root_markers = [".git"];
      };
    };
  };
}
