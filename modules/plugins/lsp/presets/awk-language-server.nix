{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.awk-language-server;

  tool = mkVendorTool {package = pkgs.awk-language-server;};
in {
  options.vim.lsp.presets.awk-language-server = {
    enable = mkLspPresetEnableOption {
      option = "awk-language-server";
      display = "AWK";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.awk-language-server = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git"];
      };
    };
  };
}
