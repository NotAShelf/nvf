{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.jq-lsp;

  tool = mkVendorTool {package = pkgs.jq-lsp;};
in {
  options.vim.lsp.presets.jq-lsp = {
    enable = mkLspPresetEnableOption {
      option = "jq-lsp";
      display = "JQ";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.jq-lsp = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git"];
      };
    };
  };
}
