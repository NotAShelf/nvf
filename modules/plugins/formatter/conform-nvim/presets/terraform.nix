{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.terraform;
  tool = mkVendorTool {package = pkgs.terraform;};
in {
  options.vim.formatter.conform-nvim.presets.terraform = {
    enable = mkFormatterPresetEnableOption {
      option = "terraform";
      display = "Terraform";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.terraform = {
        command = tool.command;
        args = ["fmt" "-no-color" "$FILENAME"];
        stdin = false;
      };
    };
  };
}
