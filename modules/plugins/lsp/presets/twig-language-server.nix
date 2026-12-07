{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.twig-language-server;
in {
  options.vim.lsp.presets.twig-language-server = {
    enable = mkLspPresetEnableOption {
      option = "twig-language-server";
      display = "Twig";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.twig-language-server.meta.mainProgram];
      lsp.servers.twig-language-server = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.twig-language-server) "--stdio"];
        root_markers = [".git"];
      };
    };
  };
}
