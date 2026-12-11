{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.sqls;
in {
  options.vim.lsp.presets.sqls = {
    enable = mkLspPresetEnableOption {
      option = "sqls";
      display = "SQL";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.sqls.meta.mainProgram];
      lsp.servers.sqls = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.sqls)];
        root_markers = ["config.yml"];
      };
    };
  };
}
