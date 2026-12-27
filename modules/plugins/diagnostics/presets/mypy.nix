{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.mypy;
  tool = mkVendorTool {package = pkgs.mypy;};
in {
  options.vim.diagnostics.presets.mypy = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "mypy";
      display = "Mypy";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.mypy.cmd = tool.command;
    };
  };
}
