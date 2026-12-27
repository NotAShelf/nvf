{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.neocmakelsp;

  tool = mkVendorTool {package = pkgs.neocmakelsp;};
in {
  options.vim.lsp.presets.neocmakelsp = {
    enable = mkLspPresetEnableOption {
      option = "neocmakelsp";
      display = "Neo CMake";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.neocmakelsp = {
        enable = true;
        cmd = [tool.command "stdio"];
        root_markers = [".git" ".gersemirc"];
        capabilities = {
          textDocument.completion.completionItem.snippetSupport = true;
        };
      };
    };
  };
}
