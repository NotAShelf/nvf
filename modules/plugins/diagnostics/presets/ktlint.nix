{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.ktlint;
  tool = mkVendorTool {package = pkgs.ktlint;};
in {
  options.vim.diagnostics.presets.ktlint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "ktlint";
      display = "ktlint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.ktlint.cmd = tool.command;
    };
  };
}
