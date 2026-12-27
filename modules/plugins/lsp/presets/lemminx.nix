{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.lemminx;

  tool = mkVendorTool {package = pkgs.lemminx;};
in {
  options.vim.lsp.presets.lemminx = {
    enable = mkLspPresetEnableOption {
      option = "lemminx";
      display = "Lemminx";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.lemminx = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git"];
      };
    };
  };
}
