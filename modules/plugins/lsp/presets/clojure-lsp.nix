{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.clojure-lsp;

  tool = mkVendorTool {package = pkgs.clojure-lsp;};
in {
  options.vim.lsp.presets.clojure-lsp = {
    enable = mkLspPresetEnableOption {
      option = "clojure-lsp";
      display = "Clojure";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.clojure-lsp = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git" "project.clj"];
      };
    };
  };
}
