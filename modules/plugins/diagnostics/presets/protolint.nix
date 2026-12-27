{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.protolint;
  tool = mkVendorTool {package = pkgs.protolint;};
in {
  options.vim.diagnostics.presets.protolint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "protolint";
      display = "`protolint`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.protolint.cmd = tool.command;
    };
  };
}
