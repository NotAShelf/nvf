{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.deadnix;
  tool = mkVendorTool {package = pkgs.deadnix;};
in {
  options.vim.diagnostics.presets.deadnix = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "deadnix";
      display = "Deadnix";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.deadnix.cmd = tool.command;
    };
  };
}
