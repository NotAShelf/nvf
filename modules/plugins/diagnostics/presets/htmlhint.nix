{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.htmlhint;
  tool = mkVendorTool {package = pkgs.htmlhint;};
in {
  options.vim.diagnostics.presets.htmlhint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "htmlhint";
      display = "HTMLHint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.htmlhint.cmd = tool.command;
    };
  };
}
