{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.rustfmt;
in {
  options.vim.formatter.conform-nvim.presets.rustfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "rustfmt";
      display = "`rustfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.rustfmt.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.rustfmt = {
        command = getVendorExe config pkgs pkgs.rustfmt;
        options.default_edition = "2024";
      };
    };
  };
}
