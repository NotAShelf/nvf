{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.ts-query-ls;
in {
  options.vim.formatter.conform-nvim.presets.ts-query-ls.enable = mkFormatterPresetEnableOption {
    option = "ts-query-ls";
    display = "`ts_query_ls`";
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.ts_query_ls.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.ts-query-ls = {
        stdin = false;
        command = getVendorExe config pkgs pkgs.ts_query_ls;
        args = [
          "format"
          "$FILENAME"
        ];
        # it only formats files ending in `.scm`
        tmpfile_format = "conform.$RANDOM.$FILENAME.scm";
      };
    };
  };
}
