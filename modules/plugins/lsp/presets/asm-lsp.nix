{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.asm-lsp;
in {
  options.vim.lsp.presets.asm-lsp = {
    enable = mkLspPresetEnableOption {
      option = "asm-lsp";
      display = "Assembly";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.asm-lsp.meta.mainProgram];
      lsp.servers.asm-lsp = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.asm-lsp)];
        root_markers = [".git" ".asm-lsp.toml"];
      };
    };
  };
}
