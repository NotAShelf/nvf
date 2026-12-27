{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.ruff;

  tool = mkVendorTool {package = pkgs.ruff;};
in {
  options.vim.lsp.presets.ruff = {
    enable = mkLspPresetEnableOption {
      option = "ruff";
      display = "Ruff";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.ruff = {
        enable = true;
        cmd = [tool.command "server"];
        root_markers = [".git"];
      };
    };
  };
}
