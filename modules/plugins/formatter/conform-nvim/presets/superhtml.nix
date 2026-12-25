{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.superhtml;
in {
  options.vim.formatter.conform-nvim.presets.superhtml = {
    enable = mkFormatterPresetEnableOption {
      option = "superhtml";
      display = "SuperHTML";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.superhtml.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.superhtml = {
        command = getVendorExe config pkgs pkgs.superhtml;
        args = ["fmt" "--stdin"];
      };
    };
  };
}
