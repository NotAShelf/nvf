{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.buf;

  tool = mkVendorTool {package = pkgs.buf;};
in {
  options.vim.lsp.presets.buf = {
    enable = mkLspPresetEnableOption {
      option = "buf";
      display = "Buf";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.buf = {
        enable = true;
        cmd = [tool.command "lsp" "serve" "--log-format=text"];
        root_markers = ["buf.yml" "buf.yaml" ".git"];
      };
    };
  };
}
