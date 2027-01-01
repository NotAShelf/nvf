{
  config,
  lib,
  ...
}: let
  inherit (builtins) toString;
  inherit (lib.attrsets) hasAttrByPath;
  inherit (lib.modules) mkIf mkMerge;
  inherit (lib.nvim.dag) entryAnywhere;
  inherit (lib.nvim.lua) toLuaObject;

  cfg = config.vim.ui.ui2;
in {
  config = mkIf cfg.enable (mkMerge [
    {
      assertions = [
        {
          assertion = !(hasAttrByPath ["setupOpts" "msg" "cmd" "height"] cfg);
          message = ''
            The option `vim.ui.ui2.setupOpts.msg.cmd.height` was deprecated in nvim 0.12 and removed in nvim 0.13.
            It can be set via `vim.ui.ui2.messageopts.maxheight`.
            Note: The unit has changed and is now in percentage, so the new default is 50.
          '';
        }
        {
          assertion = !(hasAttrByPath ["setupOpts" "msg" "msg" "timeout"] cfg);
          message = ''
            The option `vim.ui.ui2.setupOpts.msg.msg.timeout` was deprecated in nvim 0.12 and removed in nvim 0.13.
            It can be set via `vim.ui.ui2.messageopts.timeout`.
          '';
        }
      ];
    }
    (let
      messageOpts = builtins.concatStringsSep "," [
        "hit-enter"
        "history:500"
        "progress:c"
        "maxheight:${toString cfg.messageopts.maxheight}"
        "timeout:${toString cfg.messageopts.timeout}"
      ];
    in {
      vim = {
        luaConfigRC.ui2 = entryAnywhere ''
          require('vim._core.ui2').enable(${toLuaObject (cfg.setupOpts // {enable = lib.mkForce true;})})
          vim.opt.messagesopt="${messageOpts}"
        '';
      };
    })
  ]);
}
