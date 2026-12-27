{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.golines;
  tool = mkVendorTool {package = pkgs.golines;};
in {
  options.vim.formatter.conform-nvim.presets.golines = {
    enable = mkFormatterPresetEnableOption {
      option = "golines";
      display = "Go";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.golines.command = tool.command;
    };
  };
}
