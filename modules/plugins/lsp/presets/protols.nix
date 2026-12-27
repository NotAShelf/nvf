{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.protols;

  tool = mkVendorTool {package = pkgs.protols;};
in {
  options.vim.lsp.presets.protols = {
    enable = mkLspPresetEnableOption {
      option = "protols";
      display = "Protols";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.protols = {
        enable = true;
        cmd = [tool.command "--stdio"];
        root_markers = ["protols.toml" ".git"];
      };
    };
  };
}
