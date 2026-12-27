{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.generators) mkLuaInline;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.typstyle;
  tool = mkVendorTool {package = pkgs.typstyle;};
in {
  options.vim.formatter.conform-nvim.presets.typstyle = {
    enable = mkFormatterPresetEnableOption {
      option = "typstyle";
      display = "Typstyle";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.typstyle = {
        command = tool.command;
        args = mkLuaInline ''
          function(self, ctx)
            return {
              "--inplace",
              "--indent-width",
              vim.bo[ctx.buf].shiftwidth,
              "$FILENAME"
            }
          end
        '';
        stdin = false;
      };
    };
  };
}
