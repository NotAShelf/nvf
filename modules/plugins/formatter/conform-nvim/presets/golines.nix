{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.formatter.conform-nvim.presets.golines;
in {
  options.vim.formatter.conform-nvim.presets.golines = {
    enable = mkFormatterPresetEnableOption {
      option = "golines";
      display = "Go";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["golines"];
      formatter.conform-nvim.setupOpts.formatters.golines.command = getVendorExe' config pkgs pkgs.go "golines";
    };
  };
}
