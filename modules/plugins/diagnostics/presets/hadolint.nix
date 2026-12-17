{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.hadolint;
in {
  options.vim.diagnostics.presets.hadolint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "hadolint";
      display = "Hadolint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.hadolint.meta.mainProgram];
      diagnostics.nvim-lint.linters.hadolint.cmd = getVendorExe config pkgs pkgs.hadolint;
    };
  };
}
