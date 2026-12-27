{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.rubocop;
  tool = mkVendorTool {package = pkgs.rubocop;};
in {
  options.vim.formatter.conform-nvim.presets.rubocop = {
    enable = mkFormatterPresetEnableOption {
      option = "rubocop";
      display = "RuboCop";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.rubocop.command = tool.command;
    };
  };
}
