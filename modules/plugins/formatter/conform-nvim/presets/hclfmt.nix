{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.hclfmt;
in {
  options.vim.formatter.conform-nvim.presets.hclfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "hclfmt";
      display = "HCL";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.hclfmt.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.hclfmt = {
        command = getVendorExe config pkgs pkgs.hclfmt;
        stdin = true;
      };
    };
  };
}
