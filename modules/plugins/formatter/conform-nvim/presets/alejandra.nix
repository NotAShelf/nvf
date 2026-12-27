{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.alejandra;
  tool = mkVendorTool {package = pkgs.alejandra;};
in {
  options.vim.formatter.conform-nvim.presets.alejandra = {
    enable = mkFormatterPresetEnableOption {
      option = "alejandra";
      display = "Alejandra";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.alejandra.command = tool.command;
    };
  };
}
