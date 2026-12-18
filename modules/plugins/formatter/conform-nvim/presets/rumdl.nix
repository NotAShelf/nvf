{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.generators) mkLuaInline;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.rumdl;
in {
  options.vim.formatter.conform-nvim.presets.rumdl = {
    enable = mkFormatterPresetEnableOption {
      option = "rumdl";
      display = "`rumdl`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.rumdl.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.rumdl = {
        command = getVendorExe config pkgs pkgs.rumdl;
        stdin = true;
        args = mkLuaInline ''
          function(self, ctx)
            return {
              "fmt",
              "--stdin",
              "--stdin-filename", "$FILENAME",
              "--config", "MD007.indent = " .. vim.bo[ctx.buf].shiftwidth,
              "-",
            }
          end
        '';
      };
    };
  };
}
