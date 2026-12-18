{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.tofu-ls;
in {
  options.vim.lsp.presets.tofu-ls = {
    enable = mkLspPresetEnableOption {
      option = "tofu-ls";
      display = "OpenTofu";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.tofu-ls.meta.mainProgram];
      lsp.servers.tofu-ls = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.tofu-ls) "serve"];
        root_markers = [".git"];
      };
    };
  };
}
