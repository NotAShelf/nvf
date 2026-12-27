{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.tombi;
  tool = mkVendorTool {package = pkgs.tombi;};
in {
  options.vim.formatter.conform-nvim.presets.tombi = {
    enable = mkFormatterPresetEnableOption {
      option = "tombi";
      display = "Tombi";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.tombi = {
        command = tool.command;
        args = [
          "format"
          "--stdin-filepath"
          "$FILENAME"
          "-"
        ];
      };
    };
  };
}
