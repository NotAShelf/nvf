{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.mdformat;
  pkg = pkgs.python314Packages.python.withPackages (py:
    with py; [
      mdformat
      mdformat-gfm
      mdformat-front-matters
      mdformat-footnote
      mdformat-wikilink
    ]);
  tool = mkVendorTool {
    package = pkg;
    executable = "mdformat";
  };
in {
  options.vim.formatter.conform-nvim.presets.mdformat = {
    enable = mkFormatterPresetEnableOption {
      option = "mdformat";
      display = "Mdformat";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.mdformat.command = tool.command;
    };
  };
}
