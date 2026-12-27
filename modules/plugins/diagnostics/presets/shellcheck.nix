{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.shellcheck;
  tool = mkVendorTool {package = pkgs.shellcheck;};
in {
  options.vim.diagnostics.presets.shellcheck = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "shellcheck";
      display = "Shellcheck";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.shellcheck.cmd = tool.command;
    };
  };
}
