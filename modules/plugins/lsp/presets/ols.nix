{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;
  inherit (lib.generators) mkLuaInline;

  cfg = config.vim.lsp.presets.ols;
in {
  options.vim.lsp.presets.ols = {
    enable = mkLspPresetEnableOption {
      option = "ols";
      display = "Odin";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.ols.meta.mainProgram];
      lsp.servers.ols = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.ols)];
        root_dir = mkLuaInline ''
          function(bufnr, on_dir)
            local fname = vim.api.nvim_buf_get_name(bufnr)
            on_dir(util.root_pattern('ols.json', '.git', '*.odin')(fname))
          end'';
      };
    };
  };
}
