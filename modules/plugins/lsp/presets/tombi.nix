{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.tombi;
in {
  options.vim.lsp.presets.tombi = {
    enable = mkLspPresetEnableOption {
      option = "tombi";
      display = "Tombi (AI Slop)";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.tombi.meta.mainProgram];
      lsp.servers.tombi = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.tombi) "lsp"];
        root_markers = [".git" "tombi.toml"];
      };
    };
  };
}
