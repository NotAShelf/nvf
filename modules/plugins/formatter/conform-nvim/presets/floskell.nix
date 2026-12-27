{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.floskell;
  tool = mkVendorTool {package = pkgs.haskellPackages.floskell;};
in {
  options.vim.formatter.conform-nvim.presets.floskell = {
    enable = mkFormatterPresetEnableOption {
      option = "floskell";
      display = "Floskell";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.floskell = {
        command = tool.command;
        stdin = true;
      };
    };
  };
}
