{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.dotenv-linter;
in {
  options.vim.diagnostics.presets.dotenv-linter = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "dotenv-linter";
      display = "Dotenv Linter";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.dotenv-linter.meta.mainProgram];
      diagnostics.nvim-lint.linters.dotenv-linter.cmd = getVendorExe config pkgs pkgs.dotenv-linter;
    };
  };
}
