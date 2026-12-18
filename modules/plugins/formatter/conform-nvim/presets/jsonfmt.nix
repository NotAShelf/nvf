{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.jsonfmt;
in {
  options.vim.formatter.conform-nvim.presets.jsonfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "jsonfmt";
      display = "`jsonfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.jsonfmt.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.jsonfmt = {
        command = getVendorExe config pkgs pkgs.jsonfmt;
        args = ["--write" "-"];
      };
    };
  };
}
