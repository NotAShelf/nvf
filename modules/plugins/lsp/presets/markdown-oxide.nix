{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.markdown-oxide;
in {
  options.vim.lsp.presets.markdown-oxide = {
    enable = mkLspPresetEnableOption {
      option = "markdown-oxide";
      display = "Markdown Oxide";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.markdown-oxide.meta.mainProgram];
      lsp.servers.markdown-oxide = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.markdown-oxide)];
        root_markers = [".git" ".moxide.toml" ".obsidian"];
      };
    };
  };
}
