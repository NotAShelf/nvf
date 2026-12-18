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

  cfg = config.vim.formatter.conform-nvim.presets.nixfmt-rs;
in {
  options.vim.formatter.conform-nvim.presets.nixfmt-rs = {
    enable = mkFormatterPresetEnableOption {
      option = "nixfmt-rs";
      display = "`nixfmt-rs`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.nixfmt-rs.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.nixfmt-rs = {
        command = getVendorExe config pkgs pkgs.nixfmt-rs;
        args = mkLuaInline ''
          function(self, ctx)
            return {"--indent=" .. ctx.shiftwidth}
          end
        '';
      };
    };
  };
}
