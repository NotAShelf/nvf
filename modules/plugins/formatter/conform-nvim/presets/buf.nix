{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.buf;
in {
  options.vim.formatter.conform-nvim.presets.buf = {
    enable = mkFormatterPresetEnableOption {
      option = "buf";
      display = "Buf";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.buf.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.buf.command = getVendorExe config pkgs pkgs.buf;
    };
  };
}
