{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.phpantom;

  tool = mkVendorTool {package = pkgs.phpantom-lsp;};
in {
  options.vim.lsp.presets.phpantom = {
    enable = mkLspPresetEnableOption {
      option = "phpantom";
      display = "PHPantom";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.phpantom = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".phpantom.toml" "composer.json" ".php-version" ".git"];
      };
    };
  };
}
