{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.csharpier;
  tool = mkVendorTool {package = pkgs.csharpier;};
in {
  options.vim.formatter.conform-nvim.presets.csharpier = {
    enable = mkFormatterPresetEnableOption {
      option = "csharpier";
      display = "CSharpier";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.csharpier = {
        command = tool.command;
        stdin = true;
        args = ["format"];
      };
    };
  };
}
