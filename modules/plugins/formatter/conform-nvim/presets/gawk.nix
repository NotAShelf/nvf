{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.gawk;
  tool = mkVendorTool {package = pkgs.gawk;};
in {
  options.vim.formatter.conform-nvim.presets.gawk = {
    enable = mkFormatterPresetEnableOption {
      option = "gawk";
      display = "GNU AWK";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.gawk = {
        command = tool.command;
        args = ["-f" "-" "-o-"];
      };
    };
  };
}
