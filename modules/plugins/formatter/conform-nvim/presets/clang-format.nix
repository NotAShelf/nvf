{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.formatter.conform-nvim.presets.clang-format;
in {
  options.vim.formatter.conform-nvim.presets.clang-format = {
    enable = mkFormatterPresetEnableOption {
      option = "clang-format";
      display = "ClangFormat";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["clang-format"];
      formatter.conform-nvim.setupOpts.formatters.clang-format.command = getVendorExe' config pkgs pkgs.clang-tools "clang-format";
    };
  };
}
