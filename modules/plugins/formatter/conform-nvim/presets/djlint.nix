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

  cfg = config.vim.formatter.conform-nvim.presets.djlint;
  tool = mkVendorTool {package = pkgs.djlint;};
in {
  options.vim.formatter.conform-nvim.presets.djlint = {
    enable = mkFormatterPresetEnableOption {
      option = "djlint";
      display = "djLint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.djlint = {
        command = tool.command;
        args = mkLuaInline ''
          function(self, ctx)
            return {
              "--indent", ctx.shiftwidth,
              "$FILENAME",
              "--reformat",
              "-",
            }
          end
        '';
      };
    };
  };
}
