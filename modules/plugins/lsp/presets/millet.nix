{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.millet;

  tool = mkVendorTool {package = pkgs.millet;};
in {
  options.vim.lsp.presets.millet = {
    enable = mkLspPresetEnableOption {
      option = "millet";
      display = "Millet Standard ML";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.millet = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git" "millet.toml"];
      };
    };
  };
}
