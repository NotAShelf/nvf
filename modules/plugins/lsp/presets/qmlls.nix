{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.qmlls;

  tool = mkVendorTool {
    package = pkgs.kdePackages.qtdeclarative;
    executable = "qmlls";
  };
in {
  options.vim.lsp.presets.qmlls = {
    enable = mkLspPresetEnableOption {
      option = "qmlls";
      display = "QML";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.qmlls = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git"];
      };
    };
  };
}
