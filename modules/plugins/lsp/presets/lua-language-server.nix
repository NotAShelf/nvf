{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.lua-language-server;

  tool = mkVendorTool {package = pkgs.lua-language-server;};
in {
  options.vim.lsp.presets.lua-language-server = {
    enable = mkLspPresetEnableOption {
      option = "lua-language-server";
      display = "Lua";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.lua-language-server = {
        enable = true;
        cmd = [tool.command];
        root_markers = [
          ".luarc.json"
          ".luarc.jsonc"
          ".luacheckrc"
          ".stylua.toml"
          "stylua.toml"
          "selene.toml"
          "selene.yml"
          ".git"
        ];
      };
    };
  };
}
