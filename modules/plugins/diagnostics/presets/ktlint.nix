{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.ktlint;
in {
  options.vim.diagnostics.presets.ktlint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "ktlint";
      display = "ktlint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.ktlint.meta.mainProgram];
      diagnostics.nvim-lint.linters.ktlint.cmd = getVendorExe config pkgs pkgs.ktlint;
    };
  };
}
