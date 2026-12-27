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

  cfg = config.vim.formatter.conform-nvim.presets.stylua;
  tool = mkVendorTool {package = pkgs.stylua;};
in {
  options.vim.formatter.conform-nvim.presets.stylua = {
    enable = mkFormatterPresetEnableOption {
      option = "stylua";
      display = "Stylua";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.stylua = {
        command = tool.command;
        args = mkLuaInline ''
          function(self, ctx)
            local style = vim.bo[ctx.buf].expandtab and "Spaces" or "Tabs"
            return {
              "--search-parent-directories",
              "--respect-ignores",
              "--stdin-filepath",
              "$FILENAME",
              "--indent-width",
              vim.bo[ctx.buf].shiftwidth,
              "--indent-type",
              style,
              "-"
            }
          end
        '';
        range_args = mkLuaInline ''
          function(self, ctx)
            local start_offset, end_offset = util.get_offsets_from_range(ctx.buf, ctx.range)
            local style = vim.bo[ctx.buf].expandtab and "Spaces" or "Tabs"
            return {
              "--search-parent-directories",
              "--stdin-filepath",
              "$FILENAME",
              "--indent-width",
              vim.bo[ctx.buf].shiftwidth,
              "--indent-type",
              style,
              "--range-start",
              tostring(start_offset),
              "--range-end",
              tostring(end_offset),
              "-",
            }
          end,
        '';
      };
    };
  };
}
