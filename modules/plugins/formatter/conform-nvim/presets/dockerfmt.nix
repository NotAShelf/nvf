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

  cfg = config.vim.formatter.conform-nvim.presets.dockerfmt;
  tool = mkVendorTool {package = pkgs.dockerfmt;};
in {
  options.vim.formatter.conform-nvim.presets.dockerfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "dockerfmt";
      display = "`dockerfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.dockerfmt = {
        command = tool.command;
        args = mkLuaInline ''
          function(self, ctx)
            return {
              "--indent", ctx.shiftwidth,
            }
          end
        '';
      };
    };
  };
}
