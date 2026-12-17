{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.shellcheck;
in {
  options.vim.diagnostics.presets.shellcheck = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "shellcheck";
      display = "Shellcheck";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.shellcheck.meta.mainProgram];
      diagnostics.nvim-lint.linters.shellcheck.cmd = getVendorExe config pkgs pkgs.shellcheck;
    };
  };
}
