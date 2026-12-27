{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.vhdl-ls;

  tool = mkVendorTool {package = pkgs.vhdl-ls;};
in {
  options.vim.lsp.presets.vhdl-ls = {
    enable = mkLspPresetEnableOption {
      option = "vhdl-ls";
      display = "VHDL";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.vhdl-ls = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git" "vhdl_ls.toml"];
      };
    };
  };
}
