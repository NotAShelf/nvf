{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.cpplint;
in {
  options.vim.diagnostics.presets.cpplint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "cpplint";
      display = "Cpplint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.cpplint.meta.mainProgram];
      diagnostics.nvim-lint.linters.cpplint.cmd = getVendorExe config pkgs pkgs.cpplint;
    };
  };
}
