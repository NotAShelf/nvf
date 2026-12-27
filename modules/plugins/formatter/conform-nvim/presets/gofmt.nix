{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.gofmt;
  tool = mkVendorTool {
    package = pkgs.go;
    executable = "gofmt";
  };
in {
  options.vim.formatter.conform-nvim.presets.gofmt = {
    enable = mkFormatterPresetEnableOption {
      option = "gofmt";
      display = "Go";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.gofmt.command = tool.command;
    };
  };
}
