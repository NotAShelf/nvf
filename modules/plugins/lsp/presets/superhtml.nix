{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.superhtml;
in {
  options.vim.lsp.presets.superhtml = {
    enable = mkLspPresetEnableOption {
      option = "superhtml";
      display = "SuperHTML";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.superhtml.meta.mainProgram];
      lsp.servers.superhtml = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.superhtml) "lsp"];
        root_markers = [".git"];
      };
    };
  };
}
