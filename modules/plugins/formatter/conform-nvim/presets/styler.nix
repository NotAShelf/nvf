{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.styler;
  pkg = pkgs.rWrapper.override {packages = [pkgs.rPackages.styler];};
in {
  options.vim.formatter.conform-nvim.presets.styler = {
    enable = mkFormatterPresetEnableOption {
      option = "styler";
      display = "`styler`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkg.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.styler.command = getVendorExe config pkgs pkg;
    };
  };
}
