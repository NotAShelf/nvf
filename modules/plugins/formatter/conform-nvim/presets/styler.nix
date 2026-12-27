{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.styler;
  pkg = pkgs.rWrapper.override {packages = [pkgs.rPackages.styler];};
  tool = mkVendorTool {package = pkg;};
in {
  options.vim.formatter.conform-nvim.presets.styler = {
    enable = mkFormatterPresetEnableOption {
      option = "styler";
      display = "`styler`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.styler.command = tool.command;
    };
  };
}
