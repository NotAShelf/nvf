{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.mbake;
  tool = mkVendorTool {package = pkgs.mbake;};
in {
  options.vim.formatter.conform-nvim.presets.mbake = {
    enable = mkFormatterPresetEnableOption {
      option = "mbake";
      display = "🍞 mbake";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.mbake = {
        command = tool.command;
        args = [
          "format"
          "--stdin"
        ];
      };
    };
  };
}
