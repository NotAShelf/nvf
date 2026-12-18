{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.formatter.conform-nvim.presets.mdformat;
  pkg = pkgs.python314Packages.python.withPackages (py:
    with py; [
      mdformat
      mdformat-gfm
      mdformat-front-matters
      mdformat-footnote
      mdformat-wikilink
    ]);
in {
  options.vim.formatter.conform-nvim.presets.mdformat = {
    enable = mkFormatterPresetEnableOption {
      option = "mdformat";
      display = "Mdformat";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["mdformat"];
      formatter.conform-nvim.setupOpts.formatters.mdformat.command = getVendorExe' config pkgs pkg "mdformat";
    };
  };
}
