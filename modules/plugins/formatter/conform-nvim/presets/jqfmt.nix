{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.jqfmt;
in {
  options.vim.formatter.conform-nvim.presets.jqfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "jqfmt";
      display = "JQ FMT";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.jqfmt.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.jqfmt = {
        command = getVendorExe config pkgs pkgs.jqfmt;
        args = [
          "-ob"
          "-ar"
          "-op=pipe"
        ];
        stdio = true;
      };
    };
  };
}
