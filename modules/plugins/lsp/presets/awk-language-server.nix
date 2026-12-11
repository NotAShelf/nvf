{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.awk-language-server;
in {
  options.vim.lsp.presets.awk-language-server = {
    enable = mkLspPresetEnableOption {
      option = "awk-language-server";
      display = "AWK";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.awk-language-server.meta.mainProgram];
      lsp.servers.awk-language-server = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.awk-language-server)];
        root_markers = [".git"];
      };
    };
  };
}
