{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.openscad-lsp;
in {
  options.vim.lsp.presets.openscad-lsp = {
    enable = mkLspPresetEnableOption {
      option = "openscad-lsp";
      display = "Open SCAD";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.openscad-lsp.meta.mainProgram];
      lsp.servers.openscad-lsp = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.openscad-lsp) "--stdio"];
        root_markers = [".git"];
      };
    };
  };
}
