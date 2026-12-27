{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.fantomas;
  tool = mkVendorTool {package = pkgs.fantomas;};
in {
  options.vim.formatter.conform-nvim.presets.fantomas = {
    enable = mkFormatterPresetEnableOption {
      option = "fantomas";
      display = "Fantomas";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.fantomas.command = tool.command;
    };
  };
}
