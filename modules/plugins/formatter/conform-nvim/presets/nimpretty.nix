{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.generators) mkLuaInline;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.nimpretty;
  tool = mkVendorTool {
    package = pkgs.nim;
    executable = "nimpretty";
  };
in {
  options.vim.formatter.conform-nvim.presets.nimpretty = {
    enable = mkFormatterPresetEnableOption {
      option = "nimpretty";
      display = "`nimpretty`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.nimpretty = {
        command = tool.command;
        args = mkLuaInline ''
          function(self, ctx)
            return {
              "--indent:" .. ctx.shiftwidth,
              "$FILENAME",
            }
          end
        '';
      };
    };
  };
}
