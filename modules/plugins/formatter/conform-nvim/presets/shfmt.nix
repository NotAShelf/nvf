{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.shfmt;
in {
  options.vim.formatter.conform-nvim.presets.shfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "shfmt";
      display = "`shfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.shfmt.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.shfmt.command = getVendorExe config pkgs pkgs.shfmt;
    };
  };
}
