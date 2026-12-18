{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.gawk;
in {
  options.vim.formatter.conform-nvim.presets.gawk = {
    enable = mkFormatterPresetEnableOption {
      option = "gawk";
      display = "GNU AWK";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.gawk.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.gawk = {
        command = getVendorExe config pkgs pkgs.gawk;
        args = ["-f" "-" "-o-"];
      };
    };
  };
}
