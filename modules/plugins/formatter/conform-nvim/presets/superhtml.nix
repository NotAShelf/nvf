{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.superhtml;
  tool = mkVendorTool {package = pkgs.superhtml;};
in {
  options.vim.formatter.conform-nvim.presets.superhtml = {
    enable = mkFormatterPresetEnableOption {
      option = "superhtml";
      display = "SuperHTML";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.superhtml = {
        command = tool.command;
        args = ["fmt" "--stdin"];
      };
    };
  };
}
