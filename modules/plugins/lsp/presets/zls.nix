{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.zls;

  tool = mkVendorTool {package = pkgs.zls;};
in {
  options.vim.lsp.presets.zls = {
    enable = mkLspPresetEnableOption {
      option = "zls";
      display = "Zig";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.zls = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git" "zls.json"];
        workspace_required = false;
      };
    };
  };
}
