{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.angular-language-server;

  tool = mkVendorTool {package = pkgs.angular-language-server;};
in {
  options.vim.lsp.presets.angular-language-server = {
    enable = mkLspPresetEnableOption {
      option = "angular-language-server";
      display = "Angular Template";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.angular-language-server = {
        enable = true;
        cmd = [tool.command "--stdio"];
        root_markers = ["angular.json" "nx.json"];
        workspace_required = true;
      };
    };
  };
}
