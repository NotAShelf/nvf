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

  cfg = config.vim.formatter.conform-nvim.presets.djlint;
in {
  options.vim.formatter.conform-nvim.presets.djlint = {
    enable = mkFormatterPresetEnableOption {
      option = "djlint";
      display = "djLint";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.djlint.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.djlint = {
        command = getVendorExe config pkgs pkgs.djlint;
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
