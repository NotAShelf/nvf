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

  cfg = config.vim.formatter.conform-nvim.presets.nasmfmt;
in {
  options.vim.formatter.conform-nvim.presets.nasmfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "nasmfmt";
      display = "`nasmfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.nasmfmt.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.nasmfmt = {
        command = getVendorExe config pkgs pkgs.nasmfmt;
        args = mkLuaInline ''
          function(self, ctx)
            return {
              "--ii", ctx.shiftwidth,
              "$FILENAME",
            }
          end
        '';
      };
    };
  };
}
