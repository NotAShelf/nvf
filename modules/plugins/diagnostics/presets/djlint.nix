{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.djlint;
  tool = mkVendorTool {package = pkgs.djlint;};
in {
  options.vim.diagnostics.presets.djlint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "djlint";
      display = "djLint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.djlint.cmd = tool.command;
    };
  };
}
