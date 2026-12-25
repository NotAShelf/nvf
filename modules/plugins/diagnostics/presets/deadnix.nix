{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.deadnix;
in {
  options.vim.diagnostics.presets.deadnix = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "deadnix";
      display = "Deadnix";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.deadnix.meta.mainProgram];
      diagnostics.nvim-lint.linters.deadnix.cmd = getVendorExe config pkgs pkgs.deadnix;
    };
  };
}
