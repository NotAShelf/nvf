{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.formatter.conform-nvim.presets.goimports;
in {
  options.vim.formatter.conform-nvim.presets.goimports = {
    enable = mkFormatterPresetEnableOption {
      option = "goimports";
      display = "Go Imports";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["goimports"];
      formatter.conform-nvim.setupOpts.formatters.goimports.command = getVendorExe' config pkgs pkgs.gotools "goimports";
    };
  };
}
