{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.marksman;

  tool = mkVendorTool {package = pkgs.marksman;};
in {
  options.vim.lsp.presets.marksman = {
    enable = mkLspPresetEnableOption {
      option = "marksman";
      display = "Marksman";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.marksman = {
        enable = true;
        cmd = [tool.command "server"];
        root_markers = [".git" ".marksman.toml"];
      };
    };
  };
}
