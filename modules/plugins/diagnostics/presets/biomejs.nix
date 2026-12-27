{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.biomejs;
  tool = mkVendorTool {package = pkgs.biome;};
in {
  options.vim.diagnostics.presets.biomejs = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "biomejs";
      display = "Biome";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.biomejs.cmd = tool.command;
    };
  };
}
