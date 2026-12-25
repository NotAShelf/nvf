{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.stylish-haskell;
in {
  options.vim.formatter.conform-nvim.presets.stylish-haskell = {
    enable = mkFormatterPresetEnableOption {
      option = "stylish-haskell";
      display = "`stylish-haskell`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.haskellPackages.stylish-haskell.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.stylish-haskell.command = getVendorExe config pkgs pkgs.haskellPackages.stylish-haskell;
    };
  };
}
