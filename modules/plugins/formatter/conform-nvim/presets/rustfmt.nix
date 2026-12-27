{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.rustfmt;
  tool = mkVendorTool {package = pkgs.rustfmt;};
in {
  options.vim.formatter.conform-nvim.presets.rustfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "rustfmt";
      display = "`rustfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.rustfmt = {
        command = tool.command;
        options.default_edition = "2024";
      };
    };
  };
}
