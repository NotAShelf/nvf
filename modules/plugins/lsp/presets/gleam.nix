{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.gleam;
in {
  options.vim.lsp.presets.gleam = {
    enable = mkLspPresetEnableOption {
      option = "gleam";
      display = "Gleam";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.gleam.meta.mainProgram];
      lsp.servers.gleam = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.gleam) "lsp"];
        root_markers = [".git" "gleam.toml"];
      };
    };
  };
}
