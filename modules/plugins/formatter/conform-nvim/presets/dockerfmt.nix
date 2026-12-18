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

  cfg = config.vim.formatter.conform-nvim.presets.dockerfmt;
in {
  options.vim.formatter.conform-nvim.presets.dockerfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "dockerfmt";
      display = "`dockerfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.dockerfmt.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.dockerfmt = {
        command = getVendorExe config pkgs pkgs.dockerfmt;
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
