{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.python-lsp-server;

  tool = mkVendorTool {package = pkgs.python3Packages.python-lsp-server;};
in {
  options.vim.lsp.presets.python-lsp-server = {
    enable = mkLspPresetEnableOption {
      option = "python-lsp-server";
      display = "Python";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.python-lsp-server = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git"];
      };
    };
  };
}
