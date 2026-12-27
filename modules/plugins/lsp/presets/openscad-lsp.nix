{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.openscad-lsp;

  tool = mkVendorTool {package = pkgs.openscad-lsp;};
in {
  options.vim.lsp.presets.openscad-lsp = {
    enable = mkLspPresetEnableOption {
      option = "openscad-lsp";
      display = "Open SCAD";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.openscad-lsp = {
        enable = true;
        cmd = [tool.command "--stdio"];
        root_markers = [".git"];
      };
    };
  };
}
