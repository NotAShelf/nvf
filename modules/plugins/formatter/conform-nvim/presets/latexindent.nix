{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.formatter.conform-nvim.presets.latexindent;
  pkg = pkgs.texlive.withPackages (p: [p.latexindent]);
in {
  options.vim.formatter.conform-nvim.presets.latexindent = {
    enable = mkFormatterPresetEnableOption {
      option = "latexindent";
      display = "`latexindent.pl`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["latexindent"];
      formatter.conform-nvim.setupOpts.formatters.latexindent.command = getVendorExe' config pkgs pkg "latexindent";
    };
  };
}
