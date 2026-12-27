{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.mix;
  tool = mkVendorTool {
    package = pkgs.beamPackages.elixir;
    executable = "mix";
  };
in {
  options.vim.formatter.conform-nvim.presets.mix = {
    enable = mkFormatterPresetEnableOption {
      option = "mix";
      display = "`mix`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.mix.command = tool.command;
    };
  };
}
