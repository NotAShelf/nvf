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
  tool = mkVendorTool {package = pkgs.biome;};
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
        vim.vendor.executables.tools = [tool];
      }

      (mkIf cfg.biome.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.biome.command = tool.command;
      })

      (mkIf cfg.biome-check.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.biome-check.command = tool.command;
      })

      (mkIf cfg.biome-organize-imports.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.biome-organize-imports.command = tool.command;
      })
    ]
  );
}
