{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.gofumpt;
  tool = mkVendorTool {package = pkgs.gofumpt;};
in {
  options.vim.formatter.conform-nvim.presets.gofumpt = {
    enable = mkFormatterPresetEnableOption {
      option = "gofumpt";
      display = "`gofumpt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.gofumpt.command = tool.command;
    };
  };
}
