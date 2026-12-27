{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.superhtml;

  tool = mkVendorTool {package = pkgs.superhtml;};
in {
  options.vim.lsp.presets.superhtml = {
    enable = mkLspPresetEnableOption {
      option = "superhtml";
      display = "SuperHTML";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.superhtml = {
        enable = true;
        cmd = [tool.command "lsp"];
        root_markers = [".git"];
      };
    };
  };
}
