{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.dotenv-linter;
  tool = mkVendorTool {package = pkgs.dotenv-linter;};
in {
  options.vim.diagnostics.presets.dotenv-linter = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "dotenv-linter";
      display = "Dotenv Linter";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.dotenv-linter.cmd = tool.command;
    };
  };
}
