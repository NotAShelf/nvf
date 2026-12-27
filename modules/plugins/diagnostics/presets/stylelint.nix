{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.stylelint;
  tool = mkVendorTool {package = pkgs.stylelint;};
in {
  options.vim.diagnostics.presets.stylelint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "stylelint";
      display = "Stylelint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.stylelint.cmd = tool.command;
    };
  };
}
