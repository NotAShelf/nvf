{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.jsonfmt;
  tool = mkVendorTool {package = pkgs.jsonfmt;};
in {
  options.vim.formatter.conform-nvim.presets.jsonfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "jsonfmt";
      display = "`jsonfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.jsonfmt = {
        command = tool.command;
        args = ["--write" "-"];
      };
    };
  };
}
