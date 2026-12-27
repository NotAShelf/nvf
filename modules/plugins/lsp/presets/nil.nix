{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.nil;

  tool = mkVendorTool {package = pkgs.nil;};
in {
  options.vim.lsp.presets.nil = {
    enable = mkLspPresetEnableOption {
      option = "nil";
      display = "Nil";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.nil = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git"];
        settings.nil.nix.flake.autoArchive = true;
      };
    };
  };
}
