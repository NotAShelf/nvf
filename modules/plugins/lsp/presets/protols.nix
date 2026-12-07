{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.protols;
in {
  options.vim.lsp.presets.protols = {
    enable = mkLspPresetEnableOption {
      option = "protols";
      display = "Protols";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.protols.meta.mainProgram];
      lsp.servers.protols = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.protols) "--stdio"];
        root_markers = ["protols.toml" ".git"];
      };
    };
  };
}
