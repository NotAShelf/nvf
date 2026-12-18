{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.jinja-lsp;
in {
  options.vim.lsp.presets.jinja-lsp = {
    enable = mkLspPresetEnableOption {
      option = "jinja-lsp";
      display = "Jinja";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.jinja-lsp.meta.mainProgram];
      lsp.servers.jinja-lsp = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.jinja-lsp)];
        root_markers = [".git"];
      };
    };
  };
}
