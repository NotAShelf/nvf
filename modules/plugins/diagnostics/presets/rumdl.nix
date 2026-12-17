{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.rumdl;
in {
  options.vim.diagnostics.presets.rumdl = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "rumdl";
      display = "Rumdl";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.rumdl.meta.mainProgram];
      diagnostics.nvim-lint.linters.rumdl.cmd = getVendorExe config pkgs pkgs.rumdl;
    };
  };
}
