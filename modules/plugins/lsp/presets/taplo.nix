{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.taplo;

  tool = mkVendorTool {package = pkgs.taplo;};
in {
  options.vim.lsp.presets.taplo = {
    enable = mkLspPresetEnableOption {
      option = "taplo";
      display = "Taplo";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.taplo = {
        enable = true;
        cmd = [tool.command "lsp" "stdio"];
        root_markers = [".git"];
      };
    };
  };
}
