{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.statix;
  tool = mkVendorTool {package = pkgs.statix;};
in {
  options.vim.diagnostics.presets.statix = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "statix";
      display = "Statix";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.statix.cmd = tool.command;
    };
  };
}
