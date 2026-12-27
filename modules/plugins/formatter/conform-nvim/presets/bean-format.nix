{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.bean-format;
  tool = mkVendorTool {
    package = pkgs.beancount;
    executable = "bean-format";
  };
in {
  options.vim.formatter.conform-nvim.presets.bean-format = {
    enable = mkFormatterPresetEnableOption {
      option = "bean-format";
      display = "Bean Format";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.bean-format.command = tool.command;
    };
  };
}
