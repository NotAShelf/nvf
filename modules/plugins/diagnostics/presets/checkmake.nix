{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.checkmake;
  tool = mkVendorTool {package = pkgs.checkmake;};
in {
  options.vim.diagnostics.presets.checkmake = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "checkmake";
      display = "Checkmake";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.checkmake.cmd = tool.command;
    };
  };
}
