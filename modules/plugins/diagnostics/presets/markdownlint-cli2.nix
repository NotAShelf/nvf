{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.markdownlint-cli2;
  tool = mkVendorTool {package = pkgs.markdownlint-cli2;};
in {
  options.vim.diagnostics.presets.markdownlint-cli2 = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "markdownlint-cli2";
      display = "Markdownlint CLI 2";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.markdownlint-cli2.cmd = tool.command;
    };
  };
}
