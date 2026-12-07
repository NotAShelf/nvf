{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.emmet-ls;
in {
  options.vim.lsp.presets.emmet-ls = {
    enable = mkLspPresetEnableOption {
      option = "emmet-ls";
      display = "Emmet";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.emmet-ls.meta.mainProgram];
      lsp.servers.emmet-ls = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.emmet-ls) "--stdio"];
        root_markers = [".git"];
      };
    };
  };
}
