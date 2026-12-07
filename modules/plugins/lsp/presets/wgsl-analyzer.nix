{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.wgsl-analyzer;
in {
  options.vim.lsp.presets.wgsl-analyzer = {
    enable = mkLspPresetEnableOption {
      option = "wgsl-analyzer";
      display = "WGSL Analyzer";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.wgsl-analyzer.meta.mainProgram];
      lsp.servers.wgsl-analyzer = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.wgsl-analyzer)];
        root_markers = [".git"];
      };
    };
  };
}
