{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.glsl_analyzer;

  tool = mkVendorTool {package = pkgs.glsl_analyzer;};
in {
  options.vim.lsp.presets.glsl_analyzer = {
    enable = mkLspPresetEnableOption {
      option = "glsl_analyzer";
      display = "GLSL Analyzer";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.glsl_analyzer = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git"];
      };
    };
  };
}
