{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.fish-lsp;

  tool = mkVendorTool {package = pkgs.fish-lsp;};
in {
  options.vim.lsp.presets.fish-lsp = {
    enable = mkLspPresetEnableOption {
      option = "fish-lsp";
      display = "Fish";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.fish-lsp = {
        enable = true;
        cmd = [tool.command "start"];
        root_markers = ["config.fish" ".git"];
      };
    };
  };
}
