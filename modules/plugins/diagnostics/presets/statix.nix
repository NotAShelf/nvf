{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.statix;
in {
  options.vim.diagnostics.presets.statix = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "statix";
      display = "Statix";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.statix.meta.mainProgram];
      diagnostics.nvim-lint.linters.statix.cmd = getVendorExe config pkgs pkgs.statix;
    };
  };
}
