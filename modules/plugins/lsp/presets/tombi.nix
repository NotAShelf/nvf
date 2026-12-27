{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.tombi;

  tool = mkVendorTool {package = pkgs.tombi;};
in {
  options.vim.lsp.presets.tombi = {
    enable = mkLspPresetEnableOption {
      option = "tombi";
      display = "Tombi (AI Slop)";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.tombi = {
        enable = true;
        cmd = [tool.command "lsp"];
        root_markers = [".git" "tombi.toml"];
      };
    };
  };
}
