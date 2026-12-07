{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.neocmakelsp;
in {
  options.vim.lsp.presets.neocmakelsp = {
    enable = mkLspPresetEnableOption {
      option = "neocmakelsp";
      display = "Neo CMake";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.neocmakelsp.meta.mainProgram];
      lsp.servers.neocmakelsp = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.neocmakelsp) "stdio"];
        root_markers = [".git" ".gersemirc"];
        capabilities = {
          textDocument.completion.completionItem.snippetSupport = true;
        };
      };
    };
  };
}
