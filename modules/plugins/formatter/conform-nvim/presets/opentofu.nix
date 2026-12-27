{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.opentofu;
  tool = mkVendorTool {package = pkgs.opentofu;};
in {
  options.vim.formatter.conform-nvim.presets.opentofu = {
    enable = mkFormatterPresetEnableOption {
      option = "opentofu";
      display = "OpenTofu";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.opentofu = {
        command = tool.command;
        args = ["fmt" "-no-color" "$FILENAME"];
        stdin = false;
      };
    };
  };
}
