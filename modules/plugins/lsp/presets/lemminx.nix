{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.lemminx;
in {
  options.vim.lsp.presets.lemminx = {
    enable = mkLspPresetEnableOption {
      option = "lemminx";
      display = "Lemminx";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.lemminx.meta.mainProgram];
      lsp.servers.lemminx = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.lemminx)];
        root_markers = [".git"];
      };
    };
  };
}
