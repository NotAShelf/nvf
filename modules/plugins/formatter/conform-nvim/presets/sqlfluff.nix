{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.sqlfluff;
in {
  options.vim.formatter.conform-nvim.presets.sqlfluff = {
    enable = mkFormatterPresetEnableOption {
      option = "sqlfluff";
      display = "SQLFluff";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.sqlfluff.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.sqlfluff.command = getVendorExe config pkgs pkgs.sqlfluff;
    };
  };
}
