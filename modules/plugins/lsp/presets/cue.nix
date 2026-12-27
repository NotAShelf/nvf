{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.cue;

  tool = mkVendorTool {package = pkgs.cue;};
in {
  options.vim.lsp.presets.cue = {
    enable = mkLspPresetEnableOption {
      option = "cue";
      display = "Cue";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.cue = {
        enable = true;
        cmd = [tool.command "lsp"];
        root_markers = [".git" "cue.mod"];
      };
    };
  };
}
