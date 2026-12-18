{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.protolint;
in {
  options.vim.diagnostics.presets.protolint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "protolint";
      display = "`protolint`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.protolint.meta.mainProgram];
      diagnostics.nvim-lint.linters.protolint.cmd = getVendorExe config pkgs pkgs.protolint;
    };
  };
}
