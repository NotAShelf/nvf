{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.ts-query-ls;

  tool = mkVendorTool {package = pkgs.ts_query_ls;};
in {
  options.vim.lsp.presets.ts-query-ls = {
    enable = mkLspPresetEnableOption {
      option = "ts-query-ls";
      display = "Treesitter Query";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.ts-query-ls = {
        enable = true;
        cmd = [tool.command];
      };
    };
  };
}
