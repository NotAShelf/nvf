{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.lua-language-server;
in {
  options.vim.lsp.presets.lua-language-server = {
    enable = mkLspPresetEnableOption {
      option = "lua-language-server";
      display = "Lua";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.lua-language-server.meta.mainProgram];
      lsp.servers.lua-language-server = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.lua-language-server)];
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
