{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.terraform;
in {
  options.vim.formatter.conform-nvim.presets.terraform = {
    enable = mkFormatterPresetEnableOption {
      option = "terraform";
      display = "Terraform";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.terraform.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.terraform = {
        command = getVendorExe config pkgs pkgs.terraform;
        args = ["fmt" "-no-color" "$FILENAME"];
        stdin = false;
      };
    };
  };
}
