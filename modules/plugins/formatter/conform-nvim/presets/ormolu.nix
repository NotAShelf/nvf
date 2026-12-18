{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.ormolu;
in {
  options.vim.formatter.conform-nvim.presets.ormolu = {
    enable = mkFormatterPresetEnableOption {
      option = "ormolu";
      display = "Ormolu";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.haskellPackages.ormolu.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.ormolu.command = getVendorExe config pkgs pkgs.haskellPackages.ormolu;
    };
  };
}
