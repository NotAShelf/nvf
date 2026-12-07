{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.zls;
in {
  options.vim.lsp.presets.zls = {
    enable = mkLspPresetEnableOption {
      option = "zls";
      display = "Zig";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.zls.meta.mainProgram];
      lsp.servers.zls = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.zls)];
        root_markers = [".git" "zls.json"];
        workspace_required = false;
      };
    };
  };
}
