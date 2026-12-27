{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.stimulus-language-server;

  tool = mkVendorTool {package = inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.stimulus-language-server;};
in {
  options.vim.lsp.presets.stimulus-language-server = {
    enable = mkLspPresetEnableOption {
      option = "stimulus-language-server";
      display = "Stimulus";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.stimulus-language-server = {
        enable = true;
        cmd = [tool.command "--stdio"];
        root_markers = [".git"];
        workspace_required = true;
      };
    };
  };
}
