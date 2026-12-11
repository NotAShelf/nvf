{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.nil;
in {
  options.vim.lsp.presets.nil = {
    enable = mkLspPresetEnableOption {
      option = "nil";
      display = "Nil";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.nil.meta.mainProgram];
      lsp.servers.nil = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.nil)];
        root_markers = [".git"];
        settings.nil.nix.flake.autoArchive = true;
      };
    };
  };
}
