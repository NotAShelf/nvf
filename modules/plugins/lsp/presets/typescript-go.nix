{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.typescript-go;

  tool = mkVendorTool {
    package = pkgs.typescript;
    executable = "tsc";
  };
in {
  options.vim.lsp.presets.typescript-go = {
    enable = mkLspPresetEnableOption {
      option = "typescript-go";
      display = "TypeScript Go";
      extra = "Experimental.";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.typescript-go = {
        enable = true;
        cmd = [tool.command "--lsp" "--stdio"];
        root_markers = [".git" "tsconfig.json" "package.json"];
      };
    };
  };
}
