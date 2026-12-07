{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.lsp.presets.qmlls;
in {
  options.vim.lsp.presets.qmlls = {
    enable = mkLspPresetEnableOption {
      option = "qmlls";
      display = "QML";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["qmlls"];
      lsp.servers.qmlls = {
        enable = true;
        cmd = [(getVendorExe' config pkgs pkgs.kdePackages.qtdeclarative "qmlls")];
        root_markers = [".git"];
      };
    };
  };
}
