{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.gdscript-formatter;
  tool = mkVendorTool {package = pkgs.gdscript-formatter;};
in {
  options.vim.formatter.conform-nvim.presets.gdscript-formatter = {
    enable = mkFormatterPresetEnableOption {
      option = "gdscript-formatter";
      display = "GDScript Formatter";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.gdscript-formatter.command = tool.command;
    };
  };
}
