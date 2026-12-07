{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.millet;
in {
  options.vim.lsp.presets.millet = {
    enable = mkLspPresetEnableOption {
      option = "millet";
      display = "Millet Standard ML";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.millet.meta.mainProgram];
      lsp.servers.millet = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.millet)];
        root_markers = [".git" "millet.toml"];
      };
    };
  };
}
