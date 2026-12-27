{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.hadolint;
  tool = mkVendorTool {package = pkgs.hadolint;};
in {
  options.vim.diagnostics.presets.hadolint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "hadolint";
      display = "Hadolint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.hadolint.cmd = tool.command;
    };
  };
}
