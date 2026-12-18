{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.sqruff;
in {
  options.vim.formatter.conform-nvim.presets.sqruff = {
    enable = mkFormatterPresetEnableOption {
      option = "sqruff";
      display = "Sqruff";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.sqruff.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.sqruff.command = getVendorExe config pkgs pkgs.sqruff;
    };
  };
}
