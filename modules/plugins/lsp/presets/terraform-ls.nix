{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.terraform-ls;

  tool = mkVendorTool {package = pkgs.terraform-ls;};
in {
  options.vim.lsp.presets.terraform-ls = {
    enable = mkLspPresetEnableOption {
      option = "terraform-ls";
      display = "Terraform";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.terraform-ls = {
        enable = true;
        cmd = [tool.command "serve"];
        root_markers = [".git"];
      };
    };
  };
}
