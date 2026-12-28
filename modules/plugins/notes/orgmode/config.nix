{
  config,
  lib,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.dag) entryAnywhere;
  inherit (lib.nvim.binds) pushDownDefault;
  inherit (lib.nvim.lua) toLuaObject;

  cfg = config.vim.notes.orgmode;
in {
  config = mkIf cfg.enable {
    vim = {
      # Orgmode cannot run without its grammar, and tries to compile it at
      # startup if it is missing.
      startPlugins = ["orgmode" "nvim-treesitter"];
      treesitter = {
        enable = mkIf cfg.treesitter.enable true;
        grammars = [cfg.treesitter.orgPackage];
      };

      binds.whichKey.register = mkIf config.vim.vendoredKeymaps.enable (pushDownDefault {
        "<leader>o" = "+Notes";
      });

      pluginRC.orgmode = entryAnywhere ''
        require('orgmode').setup(${toLuaObject cfg.setupOpts})
      '';
    };
  };
}
