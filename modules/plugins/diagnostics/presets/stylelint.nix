{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.stylelint;
in {
  options.vim.diagnostics.presets.stylelint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "stylelint";
      display = "Stylelint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.stylelint.meta.mainProgram];
      diagnostics.nvim-lint.linters.stylelint.cmd = getVendorExe config pkgs pkgs.stylelint;
    };
  };
}
