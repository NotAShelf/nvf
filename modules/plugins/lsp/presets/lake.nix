{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.lake;

  tool = mkVendorTool {
    package = pkgs.lean4;
    executable = "lake";
  };
in {
  options.vim.lsp.presets.lake = {
    enable = mkLspPresetEnableOption {
      option = "lake";
      display = "Lake";
      defaultFiletypes = ["lean"];
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.lake = {
        enable = true;
        cmd = [tool.command "serve" "--"];
        root_markers = ["lakefile.lean" "lakefile.toml" "lean-toolchain" ".git"];
      };
    };
  };
}
