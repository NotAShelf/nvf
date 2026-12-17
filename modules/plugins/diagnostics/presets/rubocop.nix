{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.rubocop;
in {
  options.vim.diagnostics.presets.rubocop = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "rubocop";
      display = "RuboCop";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.rubocop.meta.mainProgram];
      diagnostics.nvim-lint.linters.rubocop.cmd = getVendorExe config pkgs pkgs.rubocop;
    };
  };
}
