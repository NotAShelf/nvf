{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.gdscript-formatter;
in {
  options.vim.formatter.conform-nvim.presets.gdscript-formatter = {
    enable = mkFormatterPresetEnableOption {
      option = "gdscript-formatter";
      display = "GDScript Formatter";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.gdscript-formatter.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.gdscript-formatter.command = getVendorExe config pkgs pkgs.gdscript-formatter;
    };
  };
}
