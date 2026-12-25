{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.zuban;
in {
  options.vim.lsp.presets.zuban = {
    enable = mkLspPresetEnableOption {
      option = "zuban";
      display = "Zuban";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.zuban.meta.mainProgram];
      lsp.servers.zuban = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.zuban) "server"];
        root_markers = [".git"];
      };
    };
  };
}
