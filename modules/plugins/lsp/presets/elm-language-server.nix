{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.elm-language-server;

  tool = mkVendorTool {package = pkgs.elmPackages.elm-language-server;};
in {
  options.vim.lsp.presets.elm-language-server = {
    enable = mkLspPresetEnableOption {
      option = "elm-language-server";
      display = "Elm";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.elm-language-server = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git" "elm.json"];
        workspace_required = false;
      };
    };
  };
}
