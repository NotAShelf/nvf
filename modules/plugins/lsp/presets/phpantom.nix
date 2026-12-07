{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.phpantom;
in {
  options.vim.lsp.presets.phpantom = {
    enable = mkLspPresetEnableOption {
      option = "phpantom";
      display = "PHPantom";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.phpantom-lsp.meta.mainProgram];
      lsp.servers.phpantom = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.phpantom-lsp)];
        root_markers = [".phpantom.toml" "composer.json" ".php-version" ".git"];
      };
    };
  };
}
