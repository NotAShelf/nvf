{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.ruby-lsp;
in {
  options.vim.lsp.presets.ruby-lsp = {
    enable = mkLspPresetEnableOption {
      option = "ruby-lsp";
      display = "Ruby";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.ruby-lsp.meta.mainProgram];
      lsp.servers.ruby-lsp = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.ruby-lsp)];
        root_markers = [".git"];
        init_options = {
          formatter = "auto";
        };
      };
    };
  };
}
