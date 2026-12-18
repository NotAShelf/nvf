{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.fantomas;
in {
  options.vim.formatter.conform-nvim.presets.fantomas = {
    enable = mkFormatterPresetEnableOption {
      option = "fantomas";
      display = "Fantomas";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.fantomas.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.fantomas.command = getVendorExe config pkgs pkgs.fantomas;
    };
  };
}
