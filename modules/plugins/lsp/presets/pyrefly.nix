{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.pyrefly;

  tool = mkVendorTool {package = pkgs.pyrefly;};
in {
  options.vim.lsp.presets.pyrefly = {
    enable = mkLspPresetEnableOption {
      option = "pyrefly";
      display = "Pyrefly";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.pyrefly = {
        enable = true;
        cmd = [tool.command "lsp"];
        root_markers = [".git" "pyrefly.toml"];
      };
    };
  };
}
