{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.ormolu;
  tool = mkVendorTool {package = pkgs.haskellPackages.ormolu;};
in {
  options.vim.formatter.conform-nvim.presets.ormolu = {
    enable = mkFormatterPresetEnableOption {
      option = "ormolu";
      display = "Ormolu";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.ormolu.command = tool.command;
    };
  };
}
