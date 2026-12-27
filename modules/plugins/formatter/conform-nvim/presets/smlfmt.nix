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

  cfg = config.vim.formatter.conform-nvim.presets.smlfmt;
  tool = mkVendorTool {package = pkgs.smlfmt;};
in {
  options.vim.formatter.conform-nvim.presets.smlfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "smlfmt";
      display = "`smlfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.smlfmt = {
        command = tool.command;
        stdin = false;
        args = mkLuaInline ''
          function(self, ctx)
            return {
              "--force",
              "-tab-width", ctx.shiftwidth,
              "-indent-width", ctx.shiftwidth,
              "$FILENAME",
            }
          end
        '';
      };
    };
  };
}
