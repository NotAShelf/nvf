{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.rumdl;
  tool = mkVendorTool {package = pkgs.rumdl;};
in {
  options.vim.diagnostics.presets.rumdl = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "rumdl";
      display = "Rumdl";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.rumdl.cmd = tool.command;
    };
  };
}
