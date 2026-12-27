{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.hclfmt;
  tool = mkVendorTool {package = pkgs.hclfmt;};
in {
  options.vim.formatter.conform-nvim.presets.hclfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "hclfmt";
      display = "HCL";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.hclfmt = {
        command = tool.command;
        stdin = true;
      };
    };
  };
}
