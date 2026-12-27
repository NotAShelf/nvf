{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.jinja-lsp;

  tool = mkVendorTool {package = pkgs.jinja-lsp;};
in {
  options.vim.lsp.presets.jinja-lsp = {
    enable = mkLspPresetEnableOption {
      option = "jinja-lsp";
      display = "Jinja";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.jinja-lsp = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git"];
      };
    };
  };
}
