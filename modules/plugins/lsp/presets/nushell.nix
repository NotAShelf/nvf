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

  cfg = config.vim.lsp.presets.nushell;
in {
  options.vim.lsp.presets.nushell = {
    enable = mkLspPresetEnableOption {
      option = "nushell";
      display = "NuShell";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.nushell.meta.mainProgram];
      lsp.servers.nushell = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.nushell) "--no-config-file" "--lsp"];
        root_dir = mkLuaInline ''
          function(bufnr, on_dir)
            on_dir(vim.fs.root(bufnr, { '.git' }) or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
          end
        '';
      };
    };
  };
}
