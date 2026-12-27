{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.black;
  tool = mkVendorTool {package = pkgs.black;};
in {
  options.vim.formatter.conform-nvim.presets.black = {
    enable = mkFormatterPresetEnableOption {
      option = "black";
      display = "`black`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.black = {
        command = tool.command;
        stdin = true;
      };
    };
  };
}
