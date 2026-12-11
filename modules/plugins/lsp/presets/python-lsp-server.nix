{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.python-lsp-server;
in {
  options.vim.lsp.presets.python-lsp-server = {
    enable = mkLspPresetEnableOption {
      option = "python-lsp-server";
      display = "Python";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.python3Packages.python-lsp-server.meta.mainProgram];
      lsp.servers.python-lsp-server = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.python3Packages.python-lsp-server)];
        root_markers = [".git"];
      };
    };
  };
}
