{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.just-lsp;

  tool = mkVendorTool {package = pkgs.just-lsp;};
in {
  options.vim.lsp.presets.just-lsp = {
    enable = mkLspPresetEnableOption {
      option = "just-lsp";
      display = "Just";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.just-lsp = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git" "Justfile" "justfile"];
      };
    };
  };
}
