{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.tex-fmt;
  tool = mkVendorTool {package = pkgs.tex-fmt;};
in {
  options.vim.formatter.conform-nvim.presets.tex-fmt = {
    enable = mkFormatterPresetEnableOption {
      option = "tex-fmt";
      display = "TEX-FMT";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.tex-fmt.command = tool.command;
    };
  };
}
