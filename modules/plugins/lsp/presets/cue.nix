{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.cue;
in {
  options.vim.lsp.presets.cue = {
    enable = mkLspPresetEnableOption {
      option = "cue";
      display = "Cue";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.cue.meta.mainProgram];
      lsp.servers.cue = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.cue) "lsp"];
        root_markers = [".git" "cue.mod"];
      };
    };
  };
}
