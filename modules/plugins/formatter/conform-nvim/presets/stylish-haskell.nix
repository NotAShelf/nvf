{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.stylish-haskell;
  tool = mkVendorTool {package = pkgs.haskellPackages.stylish-haskell;};
in {
  options.vim.formatter.conform-nvim.presets.stylish-haskell = {
    enable = mkFormatterPresetEnableOption {
      option = "stylish-haskell";
      display = "`stylish-haskell`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.stylish-haskell.command = tool.command;
    };
  };
}
