{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.tex-fmt;
in {
  options.vim.formatter.conform-nvim.presets.tex-fmt = {
    enable = mkFormatterPresetEnableOption {
      option = "tex-fmt";
      display = "TEX-FMT";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.tex-fmt.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.tex-fmt.command = getVendorExe config pkgs pkgs.tex-fmt;
    };
  };
}
