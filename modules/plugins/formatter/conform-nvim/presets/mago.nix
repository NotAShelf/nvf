{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf mkMerge;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets;
  tool = mkVendorTool {package = pkgs.mago;};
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
        vim.vendor.executables.tools = [tool];
      }

      (mkIf cfg.mago.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.mago = {
          command = tool.command;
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
          command = tool.command;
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
