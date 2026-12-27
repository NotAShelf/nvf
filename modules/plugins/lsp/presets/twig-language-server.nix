{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.twig-language-server;

  tool = mkVendorTool {package = pkgs.twig-language-server;};
in {
  options.vim.lsp.presets.twig-language-server = {
    enable = mkLspPresetEnableOption {
      option = "twig-language-server";
      display = "Twig";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.twig-language-server = {
        enable = true;
        cmd = [tool.command "--stdio"];
        root_markers = [".git"];
      };
    };
  };
}
