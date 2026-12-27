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

  cfg = config.vim.lsp.presets.nushell;

  tool = mkVendorTool {package = pkgs.nushell;};
in {
  options.vim.lsp.presets.nushell = {
    enable = mkLspPresetEnableOption {
      option = "nushell";
      display = "NuShell";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.nushell = {
        enable = true;
        cmd = [tool.command "--no-config-file" "--lsp"];
        root_dir = mkLuaInline ''
          function(bufnr, on_dir)
            on_dir(vim.fs.root(bufnr, { '.git' }) or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
          end
        '';
      };
    };
  };
}
