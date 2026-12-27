{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.jqfmt;
  tool = mkVendorTool {package = pkgs.jqfmt;};
in {
  options.vim.formatter.conform-nvim.presets.jqfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "jqfmt";
      display = "JQ FMT";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.jqfmt = {
        command = tool.command;
        args = [
          "-ob"
          "-ar"
          "-op=pipe"
        ];
        stdio = true;
      };
    };
  };
}
