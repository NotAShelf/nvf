{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.taplo;
in {
  options.vim.lsp.presets.taplo = {
    enable = mkLspPresetEnableOption {
      option = "taplo";
      display = "Taplo";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.taplo.meta.mainProgram];
      lsp.servers.taplo = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.taplo) "lsp" "stdio"];
        root_markers = [".git"];
      };
    };
  };
}
