{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.generators) mkLuaInline;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.formatter.conform-nvim.presets.nimpretty;
in {
  options.vim.formatter.conform-nvim.presets.nimpretty = {
    enable = mkFormatterPresetEnableOption {
      option = "nimpretty";
      display = "`nimpretty`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["nimpretty"];
      formatter.conform-nvim.setupOpts.formatters.nimpretty = {
        command = getVendorExe' config pkgs pkgs.nim "nimpretty";
        args = mkLuaInline ''
          function(self, ctx)
            return {
              "--indent:" .. ctx.shiftwidth,
              "$FILENAME",
            }
          end
        '';
      };
    };
  };
}
