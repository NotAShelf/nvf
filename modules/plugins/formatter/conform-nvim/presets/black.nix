{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.black;
in {
  options.vim.formatter.conform-nvim.presets.black = {
    enable = mkFormatterPresetEnableOption {
      option = "black";
      display = "`black`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.black.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.black = {
        command = getVendorExe config pkgs pkgs.black;
        stdin = true;
      };
    };
  };
}
