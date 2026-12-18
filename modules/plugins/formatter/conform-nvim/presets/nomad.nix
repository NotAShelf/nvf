{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.nomad;
in {
  options.vim.formatter.conform-nvim.presets.nomad = {
    enable = mkFormatterPresetEnableOption {
      option = "nomad";
      display = "Nomad";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.nomad.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.nomad = {
        command = getVendorExe config pkgs pkgs.nomad;
        args = ["fmt" "$FILENAME"];
        stdin = false;
      };
    };
  };
}
