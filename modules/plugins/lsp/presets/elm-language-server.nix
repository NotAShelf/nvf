{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.elm-language-server;
in {
  options.vim.lsp.presets.elm-language-server = {
    enable = mkLspPresetEnableOption {
      option = "elm-language-server";
      display = "Elm";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.elmPackages.elm-language-server.meta.mainProgram];
      lsp.servers.elm-language-server = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.elmPackages.elm-language-server)];
        root_markers = [".git" "elm.json"];
        workspace_required = false;
      };
    };
  };
}
