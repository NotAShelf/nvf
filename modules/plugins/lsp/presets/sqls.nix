{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.sqls;

  tool = mkVendorTool {package = pkgs.sqls;};
in {
  options.vim.lsp.presets.sqls = {
    enable = mkLspPresetEnableOption {
      option = "sqls";
      display = "SQL";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.sqls = {
        enable = true;
        cmd = [tool.command];
        root_markers = ["config.yml"];
      };
    };
  };
}
