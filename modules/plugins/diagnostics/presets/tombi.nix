{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.tombi;
in {
  options.vim.diagnostics.presets.tombi = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "tombi";
      display = "Tombi";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.tombi.meta.mainProgram];
      diagnostics.nvim-lint.linters.tombi = {
        cmd = getVendorExe config pkgs pkgs.tombi;
        args = ["lint"];
      };
    };
  };
}
