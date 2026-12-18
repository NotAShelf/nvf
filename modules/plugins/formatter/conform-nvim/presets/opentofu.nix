{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.opentofu;
in {
  options.vim.formatter.conform-nvim.presets.opentofu = {
    enable = mkFormatterPresetEnableOption {
      option = "opentofu";
      display = "OpenTofu";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.opentofu.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.opentofu = {
        command = getVendorExe config pkgs pkgs.opentofu;
        args = ["fmt" "-no-color" "$FILENAME"];
        stdin = false;
      };
    };
  };
}
