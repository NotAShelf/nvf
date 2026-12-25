{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.mbake;
in {
  options.vim.formatter.conform-nvim.presets.mbake = {
    enable = mkFormatterPresetEnableOption {
      option = "mbake";
      display = "🍞 mbake";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.mbake.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.mbake = {
        command = getVendorExe config pkgs pkgs.mbake;
        args = [
          "format"
          "--stdin"
        ];
      };
    };
  };
}
