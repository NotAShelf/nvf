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

  cfg = config.vim.formatter.conform-nvim.presets.isort;
  tool = mkVendorTool {package = pkgs.isort;};
in {
  options.vim.formatter.conform-nvim.presets.isort = {
    enable = mkFormatterPresetEnableOption {
      option = "isort";
      display = "`isort`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.isort = {
        command = tool.command;
        args = mkLuaInline ''
          function(self, ctx)
            local indent = vim.bo[ctx.buf].expandtab and string.rep(" ", vim.bo[ctx.buf].shiftwidth) or "\t"
            return {
              "--stdout",
              "--indent", indent,
              "--filename", "$FILENAME",
              "-",
            }
          end
        '';
      };
    };
  };
}
