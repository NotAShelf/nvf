{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.gleam;

  tool = mkVendorTool {package = pkgs.gleam;};
in {
  options.vim.lsp.presets.gleam = {
    enable = mkLspPresetEnableOption {
      option = "gleam";
      display = "Gleam";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.gleam = {
        enable = true;
        cmd = [tool.command "lsp"];
        root_markers = [".git" "gleam.toml"];
      };
    };
  };
}
