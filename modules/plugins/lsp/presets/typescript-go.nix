{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.lsp.presets.typescript-go;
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
      vendor.executables.checks = ["tsc"];
      lsp.servers.typescript-go = {
        enable = true;
        cmd = [(getVendorExe' config pkgs pkgs.typescript "tsc") "--lsp" "--stdio"];
        root_markers = [".git" "tsconfig.json" "package.json"];
      };
    };
  };
}
