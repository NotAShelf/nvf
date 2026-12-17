{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.djlint;
in {
  options.vim.diagnostics.presets.djlint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "djlint";
      display = "djLint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.djlint.meta.mainProgram];
      diagnostics.nvim-lint.linters.djlint.cmd = getVendorExe config pkgs pkgs.djlint;
    };
  };
}
