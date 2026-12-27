{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.ruby-lsp;

  tool = mkVendorTool {package = pkgs.ruby-lsp;};
in {
  options.vim.lsp.presets.ruby-lsp = {
    enable = mkLspPresetEnableOption {
      option = "ruby-lsp";
      display = "Ruby";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.ruby-lsp = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git"];
        init_options = {
          formatter = "auto";
        };
      };
    };
  };
}
