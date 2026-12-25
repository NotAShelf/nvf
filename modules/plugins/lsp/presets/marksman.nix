{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.marksman;
in {
  options.vim.lsp.presets.marksman = {
    enable = mkLspPresetEnableOption {
      option = "marksman";
      display = "Marksman";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.marksman.meta.mainProgram];
      lsp.servers.marksman = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.marksman) "server"];
        root_markers = [".git" ".marksman.toml"];
      };
    };
  };
}
