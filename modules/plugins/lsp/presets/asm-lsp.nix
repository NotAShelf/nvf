{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.asm-lsp;

  tool = mkVendorTool {package = pkgs.asm-lsp;};
in {
  options.vim.lsp.presets.asm-lsp = {
    enable = mkLspPresetEnableOption {
      option = "asm-lsp";
      display = "Assembly";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.asm-lsp = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git" ".asm-lsp.toml"];
      };
    };
  };
}
