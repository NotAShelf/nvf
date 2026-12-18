{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf mkMerge;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets;
in {
  options.vim.formatter.conform-nvim.presets = {
    mago = {
      enable = mkFormatterPresetEnableOption {
        option = "mago";
        display = "Mago";
      };
    };
    mago-fix = {
      enable = mkFormatterPresetEnableOption {
        option = "mago-fix";
        display = "Mago";
        extra = "This variant runs automatic linter fixes.";
      };
    };
  };

  config = mkIf (cfg.mago.enable || cfg.mago-fix.enable) (
    mkMerge [
      {
        vim.vendor.executables.checks = [pkgs.mago.meta.mainProgram];
      }

      (mkIf cfg.mago.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.mago = {
          command = getVendorExe config pkgs pkgs.mago;
          stdin = true;
          args = [
            "--colors=never"
            "format"
            "--stdin-input"
          ];
        };
      })

      (mkIf cfg.mago-fix.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.mago-fix = {
          command = getVendorExe config pkgs pkgs.mago;
          stdin = true;
          args = [
            "--colors=never"
            "lint"
            "--stdin-input"
            "--fix"
            "--format-after-fix"
          ];
        };
      })
    ]
  );
}
