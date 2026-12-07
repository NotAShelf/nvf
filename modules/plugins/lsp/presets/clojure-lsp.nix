{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.clojure-lsp;
in {
  options.vim.lsp.presets.clojure-lsp = {
    enable = mkLspPresetEnableOption {
      option = "clojure-lsp";
      display = "Clojure";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.clojure-lsp.meta.mainProgram];
      lsp.servers.clojure-lsp = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.clojure-lsp)];
        root_markers = [".git" "project.clj"];
      };
    };
  };
}
