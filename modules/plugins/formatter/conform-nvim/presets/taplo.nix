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

  cfg = config.vim.formatter.conform-nvim.presets.taplo;
  tool = mkVendorTool {package = pkgs.taplo;};
in {
  options.vim.formatter.conform-nvim.presets.taplo = {
    enable = mkFormatterPresetEnableOption {
      option = "taplo";
      display = "Taplo";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.taplo = {
        command = tool.command;
        args = mkLuaInline ''
          function(self, ctx)
            local indent = not vim.bo[ctx.buf].expandtab and "\t" or string.rep(" ", vim.bo[ctx.buf].shiftwidth)
            return {
              "format",
              "--stdin-filepath",
              "$FILENAME",
              "--option=align_entries=true",
              "--option=indent_string=" .. indent,
              "-"
            }
          end
        '';
      };
    };
  };
}
