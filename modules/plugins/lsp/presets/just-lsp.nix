{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.just-lsp;
in {
  options.vim.lsp.presets.just-lsp = {
    enable = mkLspPresetEnableOption {
      option = "just-lsp";
      display = "Just";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.just-lsp.meta.mainProgram];
      lsp.servers.just-lsp = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.just-lsp)];
        root_markers = [".git" "Justfile" "justfile"];
      };
    };
  };
}
