{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.htmlhint;
in {
  options.vim.diagnostics.presets.htmlhint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "htmlhint";
      display = "HTMLHint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.htmlhint.meta.mainProgram];
      diagnostics.nvim-lint.linters.htmlhint.cmd = getVendorExe config pkgs pkgs.htmlhint;
    };
  };
}
