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

  cfg = config.vim.lsp.presets.nimlsp;
in {
  options.vim.lsp.presets.nimlsp = {
    enable = mkLspPresetEnableOption {
      option = "nimlsp";
      display = "Nim";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.nimlsp.meta.mainProgram];
      lsp.servers.nimlsp = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.nimlsp)];
        root_dir = mkLuaInline ''
          function(bufnr, on_dir)
            local fname = vim.api.nvim_buf_get_name(bufnr)
            on_dir(
              util.root_pattern '*.nimble'(fname) or vim.fs.dirname(vim.fs.find('.git', { path = fname, upward = true })[1])
            )
          end
        '';
      };
    };
  };
}
