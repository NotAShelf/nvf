{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.generators) mkLuaInline;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.nimlsp;

  tool = mkVendorTool {package = pkgs.nimlsp;};
in {
  options.vim.lsp.presets.nimlsp = {
    enable = mkLspPresetEnableOption {
      option = "nimlsp";
      display = "Nim";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.nimlsp = {
        enable = true;
        cmd = [tool.command];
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
