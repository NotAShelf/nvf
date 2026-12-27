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

  cfg = config.vim.lsp.presets.phan;

  tool = mkVendorTool {package = pkgs.php85Packages.phan;};
in {
  options.vim.lsp.presets.phan = {
    enable = mkLspPresetEnableOption {
      option = "phan";
      display = "Phan";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.phan = {
        enable = true;
        cmd = [
          tool.command
          "-m"
          "json"
          "--no-color"
          "--no-progress-bar"
          "-x"
          "-u"
          "-S"
          "--language-server-on-stdin"
          "--allow-polyfill-parser"
        ];
        root_dir = mkLuaInline ''
          function(bufnr, on_dir)
            local fname = vim.api.nvim_buf_get_name(bufnr)
            local cwd = assert(vim.uv.cwd())
            local root = vim.fs.root(fname, { 'composer.json', '.git' })

            -- prefer cwd if root is a descendant
            on_dir(root and vim.fs.relpath(cwd, root) and cwd)
          end
        '';
      };
    };
  };
}
