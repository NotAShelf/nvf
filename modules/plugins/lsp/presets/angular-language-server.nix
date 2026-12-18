{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.angular-language-server;
in {
  options.vim.lsp.presets.angular-language-server = {
    enable = mkLspPresetEnableOption {
      option = "angular-language-server";
      display = "Angular Template";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.angular-language-server.meta.mainProgram];
      lsp.servers.angular-language-server = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.angular-language-server) "--stdio"];
        root_markers = ["angular.json" "nx.json"];
        workspace_required = true;
      };
    };
  };
}
