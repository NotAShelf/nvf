{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.terraform-ls;
in {
  options.vim.lsp.presets.terraform-ls = {
    enable = mkLspPresetEnableOption {
      option = "terraform-ls";
      display = "Terraform";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.terraform-ls.meta.mainProgram];
      lsp.servers.terraform-ls = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.terraform-ls) "serve"];
        root_markers = [".git"];
      };
    };
  };
}
