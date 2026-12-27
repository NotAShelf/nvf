{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.tofu-ls;

  tool = mkVendorTool {package = pkgs.tofu-ls;};
in {
  options.vim.lsp.presets.tofu-ls = {
    enable = mkLspPresetEnableOption {
      option = "tofu-ls";
      display = "OpenTofu";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.tofu-ls = {
        enable = true;
        cmd = [tool.command "serve"];
        root_markers = [".git"];
      };
    };
  };
}
