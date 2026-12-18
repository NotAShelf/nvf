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
    biome = {
      enable = mkFormatterPresetEnableOption {
        option = "biome";
        display = "Biome";
      };
    };
    biome-check = {
      enable = mkFormatterPresetEnableOption {
        option = "biome-check";
        display = "Biome";
        extra = "This variant runs automatic linter fixes.";
      };
    };
    biome-organize-imports = {
      enable = mkFormatterPresetEnableOption {
        option = "biome-organize-imports";
        display = "Biome";
        extra = "This variant organizes imports.";
      };
    };
  };

  config = mkIf (cfg.biome.enable || cfg.biome-check.enable || cfg.biome-organize-imports.enable) (
    mkMerge [
      {
        vim.vendor.executables.checks = [pkgs.biome.meta.mainProgram];
      }

      (mkIf cfg.biome.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.biome.command = getVendorExe config pkgs pkgs.biome;
      })

      (mkIf cfg.biome-check.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.biome-check.command = getVendorExe config pkgs pkgs.biome;
      })

      (mkIf cfg.biome-organize-imports.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.biome-organize-imports.command = getVendorExe config pkgs pkgs.biome;
      })
    ]
  );
}
