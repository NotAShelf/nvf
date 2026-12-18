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

  cfg = config.vim.formatter.conform-nvim.presets.nixfmt;
in {
  options.vim.formatter.conform-nvim.presets.nixfmt = {
    enable = mkFormatterPresetEnableOption {
      option = "nixfmt";
      display = "`nixfmt`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.nixfmt.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.nixfmt = {
        command = getVendorExe config pkgs pkgs.nixfmt;
        args = mkLuaInline ''
          function(self, ctx)
            return {"--indent=" .. ctx.shiftwidth}
          end
        '';
      };
    };
  };
}
