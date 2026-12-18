{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.formatter.conform-nvim.presets.mix;
in {
  options.vim.formatter.conform-nvim.presets.mix = {
    enable = mkFormatterPresetEnableOption {
      option = "mix";
      display = "`mix`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["mix"];
      formatter.conform-nvim.setupOpts.formatters.mix.command = getVendorExe' config pkgs pkgs.beamPackages.elixir "mix";
    };
  };
}
