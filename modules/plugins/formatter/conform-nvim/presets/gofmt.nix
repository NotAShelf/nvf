{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.formatter.conform-nvim.presets.gofmt;
in {
  options.vim.formatter.conform-nvim.presets.gofmt = {
    enable = mkFormatterPresetEnableOption {
      option = "gofmt";
      display = "Go";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["gofmt"];
      formatter.conform-nvim.setupOpts.formatters.gofmt.command = getVendorExe' config pkgs pkgs.go "gofmt";
    };
  };
}
