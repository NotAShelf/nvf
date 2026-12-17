{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.selene;
in {
  options.vim.diagnostics.presets.selene = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "selene";
      display = "Selene";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.selene.meta.mainProgram];
      diagnostics.nvim-lint.linters.selene.cmd = getVendorExe config pkgs pkgs.selene;
    };
  };
}
