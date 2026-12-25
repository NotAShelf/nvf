{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.formatter.conform-nvim.presets.fish-indent;
in {
  options.vim.formatter.conform-nvim.presets.fish-indent = {
    enable = mkFormatterPresetEnableOption {
      option = "fish-indent";
      display = "`fish_indent`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["fish_indent"];
      formatter.conform-nvim.setupOpts.formatters.fish-indent.command = getVendorExe' config pkgs pkgs.fish "fish_indent";
    };
  };
}
