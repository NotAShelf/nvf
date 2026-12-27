{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.clang-format;
  tool = mkVendorTool {
    package = pkgs.clang-tools;
    executable = "clang-format";
  };
in {
  options.vim.formatter.conform-nvim.presets.clang-format = {
    enable = mkFormatterPresetEnableOption {
      option = "clang-format";
      display = "ClangFormat";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.clang-format.command = tool.command;
    };
  };
}
