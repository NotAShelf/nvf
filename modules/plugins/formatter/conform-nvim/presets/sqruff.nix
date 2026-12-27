{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.sqruff;
  tool = mkVendorTool {package = pkgs.sqruff;};
in {
  options.vim.formatter.conform-nvim.presets.sqruff = {
    enable = mkFormatterPresetEnableOption {
      option = "sqruff";
      display = "Sqruff";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.sqruff.command = tool.command;
    };
  };
}
