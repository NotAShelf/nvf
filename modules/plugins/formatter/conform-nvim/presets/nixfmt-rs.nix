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

  cfg = config.vim.formatter.conform-nvim.presets.nixfmt-rs;
  tool = mkVendorTool {package = pkgs.nixfmt-rs;};
in {
  options.vim.formatter.conform-nvim.presets.nixfmt-rs = {
    enable = mkFormatterPresetEnableOption {
      option = "nixfmt-rs";
      display = "`nixfmt-rs`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.nixfmt-rs = {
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
