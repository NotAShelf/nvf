{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.nomad;
  tool = mkVendorTool {package = pkgs.nomad;};
in {
  options.vim.formatter.conform-nvim.presets.nomad = {
    enable = mkFormatterPresetEnableOption {
      option = "nomad";
      display = "Nomad";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.nomad = {
        command = tool.command;
        args = ["fmt" "$FILENAME"];
        stdin = false;
      };
    };
  };
}
