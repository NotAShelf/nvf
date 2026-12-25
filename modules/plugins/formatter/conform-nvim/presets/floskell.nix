{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.floskell;
in {
  options.vim.formatter.conform-nvim.presets.floskell = {
    enable = mkFormatterPresetEnableOption {
      option = "floskell";
      display = "Floskell";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.haskellPackages.floskell.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.floskell = {
        command = getVendorExe config pkgs pkgs.haskellPackages.floskell;
        stdin = true;
      };
    };
  };
}
