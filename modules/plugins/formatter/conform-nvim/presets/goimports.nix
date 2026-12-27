{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.goimports;
  tool = mkVendorTool {
    package = pkgs.gotools;
    executable = "goimports";
  };
in {
  options.vim.formatter.conform-nvim.presets.goimports = {
    enable = mkFormatterPresetEnableOption {
      option = "goimports";
      display = "Go Imports";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.goimports.command = tool.command;
    };
  };
}
