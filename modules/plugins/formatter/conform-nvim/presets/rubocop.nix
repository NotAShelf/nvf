{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.rubocop;
in {
  options.vim.formatter.conform-nvim.presets.rubocop = {
    enable = mkFormatterPresetEnableOption {
      option = "rubocop";
      display = "RuboCop";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.rubocop.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.rubocop.command = getVendorExe config pkgs pkgs.rubocop;
    };
  };
}
