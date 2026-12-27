{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.sqlfluff;
  tool = mkVendorTool {package = pkgs.sqlfluff;};
in {
  options.vim.formatter.conform-nvim.presets.sqlfluff = {
    enable = mkFormatterPresetEnableOption {
      option = "sqlfluff";
      display = "SQLFluff";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.sqlfluff.command = tool.command;
    };
  };
}
