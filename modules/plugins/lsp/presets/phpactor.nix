{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.phpactor;
in {
  options.vim.lsp.presets.phpactor = {
    enable = mkLspPresetEnableOption {
      option = "phpactor";
      display = "PHPActor";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.phpactor.meta.mainProgram];
      lsp.servers.phpactor = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.phpactor) "language-server"];
        root_markers = [".git" ".phpactor.json" ".phpactor.yml"];
        workspace_required = true;
      };
    };
  };
}
