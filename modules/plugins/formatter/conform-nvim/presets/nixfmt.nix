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

  cfg = config.vim.formatter.conform-nvim.presets.nixfmt;
  tool = mkVendorTool {package = pkgs.nixfmt;};
in {
  options.vim.formatter.conform-nvim.presets.nixfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "nixfmt";
      display = "`nixfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.nixfmt = {
        command = tool.command;
        args = mkLuaInline ''
          function(self, ctx)
            return {"--indent=" .. ctx.shiftwidth}
          end
        '';
      };
    };
  };
}
