{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.phpstan;
in {
  options.vim.diagnostics.presets.phpstan = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "phpstan";
      display = "PHPStan";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.phpstan.meta.mainProgram];
      diagnostics.nvim-lint.linters.phpstan.cmd = getVendorExe config pkgs pkgs.phpstan;
    };
  };
}
