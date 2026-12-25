{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.tombi;
in {
  options.vim.formatter.conform-nvim.presets.tombi = {
    enable = mkFormatterPresetEnableOption {
      option = "tombi";
      display = "Tombi";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.tombi.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.tombi = {
        command = getVendorExe config pkgs pkgs.tombi;
        args = [
          "format"
          "--stdin-filepath"
          "$FILENAME"
          "-"
        ];
      };
    };
  };
}
