{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.biomejs;
in {
  options.vim.diagnostics.presets.biomejs = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "biomejs";
      display = "Biome";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.biome.meta.mainProgram];
      diagnostics.nvim-lint.linters.biomejs.cmd = getVendorExe config pkgs pkgs.biome;
    };
  };
}
