{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.ts-query-ls;
in {
  options.vim.lsp.presets.ts-query-ls = {
    enable = mkLspPresetEnableOption {
      option = "ts-query-ls";
      display = "Treesitter Query";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.ts_query_ls.meta.mainProgram];
      lsp.servers.ts-query-ls = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.ts_query_ls)];
      };
    };
  };
}
