{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.markdown-oxide;

  tool = mkVendorTool {package = pkgs.markdown-oxide;};
in {
  options.vim.lsp.presets.markdown-oxide = {
    enable = mkLspPresetEnableOption {
      option = "markdown-oxide";
      display = "Markdown Oxide";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.markdown-oxide = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git" ".moxide.toml" ".obsidian"];
      };
    };
  };
}
