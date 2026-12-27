{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.zuban;

  tool = mkVendorTool {package = pkgs.zuban;};
in {
  options.vim.lsp.presets.zuban = {
    enable = mkLspPresetEnableOption {
      option = "zuban";
      display = "Zuban";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.zuban = {
        enable = true;
        cmd = [tool.command "server"];
        root_markers = [".git"];
      };
    };
  };
}
