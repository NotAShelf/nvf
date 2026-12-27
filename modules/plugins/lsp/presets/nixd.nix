{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.nixd;

  tool = mkVendorTool {package = pkgs.nixd;};
in {
  options.vim.lsp.presets.nixd = {
    enable = mkLspPresetEnableOption {
      option = "nixd";
      display = "`nixd`";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.nixd = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git"];
      };
    };
  };
}
