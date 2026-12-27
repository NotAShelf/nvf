{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.ty;

  tool = mkVendorTool {package = pkgs.ty;};
in {
  options.vim.lsp.presets.ty = {
    enable = mkLspPresetEnableOption {
      option = "ty";
      display = "ty";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.ty = {
        enable = true;
        cmd = [tool.command "server"];
        root_markers = [".git"];
      };
    };
  };
}
