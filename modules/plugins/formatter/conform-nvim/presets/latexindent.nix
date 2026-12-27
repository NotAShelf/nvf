{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.latexindent;
  pkg = pkgs.texlive.withPackages (p: [p.latexindent]);
  tool = mkVendorTool {
    package = pkg;
    executable = "latexindent";
  };
in {
  options.vim.formatter.conform-nvim.presets.latexindent = {
    enable = mkFormatterPresetEnableOption {
      option = "latexindent";
      display = "`latexindent.pl`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.latexindent.command = tool.command;
    };
  };
}
