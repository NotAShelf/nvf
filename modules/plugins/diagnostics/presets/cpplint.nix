{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.cpplint;
  tool = mkVendorTool {package = pkgs.cpplint;};
in {
  options.vim.diagnostics.presets.cpplint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "cpplint";
      display = "Cpplint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.cpplint.cmd = tool.command;
    };
  };
}
