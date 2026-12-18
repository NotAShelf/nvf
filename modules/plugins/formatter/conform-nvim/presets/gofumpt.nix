{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.gofumpt;
in {
  options.vim.formatter.conform-nvim.presets.gofumpt = {
    enable = mkFormatterPresetEnableOption {
      option = "gofumpt";
      display = "`gofumpt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.gofumpt.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.gofumpt.command = getVendorExe config pkgs pkgs.gofumpt;
    };
  };
}
