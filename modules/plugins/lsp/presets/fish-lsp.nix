{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.fish-lsp;
in {
  options.vim.lsp.presets.fish-lsp = {
    enable = mkLspPresetEnableOption {
      option = "fish-lsp";
      display = "Fish";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.fish-lsp.meta.mainProgram];
      lsp.servers.fish-lsp = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.fish-lsp) "start"];
        root_markers = ["config.fish" ".git"];
      };
    };
  };
}
