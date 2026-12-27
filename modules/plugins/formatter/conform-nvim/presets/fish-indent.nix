{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.fish-indent;
  tool = mkVendorTool {
    package = pkgs.fish;
    executable = "fish_indent";
  };
in {
  options.vim.formatter.conform-nvim.presets.fish-indent = {
    enable = mkFormatterPresetEnableOption {
      option = "fish-indent";
      display = "`fish_indent`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.fish-indent.command = tool.command;
    };
  };
}
