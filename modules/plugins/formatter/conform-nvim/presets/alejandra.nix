{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.alejandra;
in {
  options.vim.formatter.conform-nvim.presets.alejandra = {
    enable = mkFormatterPresetEnableOption {
      option = "alejandra";
      display = "Alejandra";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.alejandra.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.alejandra.command = getVendorExe config pkgs pkgs.alejandra;
    };
  };
}
