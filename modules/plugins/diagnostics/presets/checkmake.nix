{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.checkmake;
in {
  options.vim.diagnostics.presets.checkmake = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "checkmake";
      display = "Checkmake";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.checkmake.meta.mainProgram];
      diagnostics.nvim-lint.linters.checkmake.cmd = getVendorExe config pkgs pkgs.checkmake;
    };
  };
}
