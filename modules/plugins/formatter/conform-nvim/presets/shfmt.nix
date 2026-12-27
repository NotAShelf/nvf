{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.shfmt;
  tool = mkVendorTool {package = pkgs.shfmt;};
in {
  options.vim.formatter.conform-nvim.presets.shfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "shfmt";
      display = "`shfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.shfmt.command = tool.command;
    };
  };
}
