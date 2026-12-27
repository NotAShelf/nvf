{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.rubocop;
  tool = mkVendorTool {package = pkgs.rubocop;};
in {
  options.vim.diagnostics.presets.rubocop = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "rubocop";
      display = "RuboCop";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.rubocop.cmd = tool.command;
    };
  };
}
