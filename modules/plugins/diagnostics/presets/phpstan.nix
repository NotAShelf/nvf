{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.phpstan;
  tool = mkVendorTool {package = pkgs.phpstan;};
in {
  options.vim.diagnostics.presets.phpstan = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "phpstan";
      display = "PHPStan";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.phpstan.cmd = tool.command;
    };
  };
}
