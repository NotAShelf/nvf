{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.mypy;
in {
  options.vim.diagnostics.presets.mypy = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "mypy";
      display = "Mypy";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.mypy.meta.mainProgram];
      diagnostics.nvim-lint.linters.mypy.cmd = getVendorExe config pkgs pkgs.mypy;
    };
  };
}
