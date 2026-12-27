{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.asmfmt;
  tool = mkVendorTool {package = pkgs.asmfmt;};
in {
  options.vim.formatter.conform-nvim.presets.asmfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "asmfmt";
      display = "Go Assembler";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.asmfmt = {
        command = tool.command;
        stdin = true;
      };
    };
  };
}
