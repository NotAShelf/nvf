{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.emmet-ls;

  tool = mkVendorTool {package = pkgs.emmet-ls;};
in {
  options.vim.lsp.presets.emmet-ls = {
    enable = mkLspPresetEnableOption {
      option = "emmet-ls";
      display = "Emmet";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.emmet-ls = {
        enable = true;
        cmd = [tool.command "--stdio"];
        root_markers = [".git"];
      };
    };
  };
}
