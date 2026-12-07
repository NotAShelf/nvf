{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.ty;
in {
  options.vim.lsp.presets.ty = {
    enable = mkLspPresetEnableOption {
      option = "ty";
      display = "ty";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.ty.meta.mainProgram];
      lsp.servers.ty = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.ty) "server"];
        root_markers = [".git"];
      };
    };
  };
}
