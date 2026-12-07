{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.pyrefly;
in {
  options.vim.lsp.presets.pyrefly = {
    enable = mkLspPresetEnableOption {
      option = "pyrefly";
      display = "Pyrefly";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.pyrefly.meta.mainProgram];
      lsp.servers.pyrefly = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.pyrefly) "lsp"];
        root_markers = [".git" "pyrefly.toml"];
      };
    };
  };
}
