{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.sqruff;
in {
  options.vim.diagnostics.presets.sqruff = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "sqruff";
      display = "Sqruff";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.sqruff.meta.mainProgram];
      diagnostics.nvim-lint.linters.sqruff = {
        cmd = getVendorExe config pkgs pkgs.sqruff;
        args = ["lint" "--format=json" "-"];
      };
    };
  };
}
