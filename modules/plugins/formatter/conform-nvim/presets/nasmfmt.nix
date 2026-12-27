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

  cfg = config.vim.formatter.conform-nvim.presets.nasmfmt;
  tool = mkVendorTool {package = pkgs.nasmfmt;};
in {
  options.vim.formatter.conform-nvim.presets.nasmfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "nasmfmt";
      display = "`nasmfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.nasmfmt = {
        command = tool.command;
        args = mkLuaInline ''
          function(self, ctx)
            return {
              "--ii", ctx.shiftwidth,
              "$FILENAME",
            }
          end
        '';
      };
    };
  };
}
