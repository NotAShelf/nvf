{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.meta) getExe';

  cfg = config.vim.lsp.presets.lake;
in {
  options.vim.lsp.presets.lake = {
    enable = mkLspPresetEnableOption {
      option = "lake";
      display = "Lake";
      defaultFiletypes = ["lean"];
    };
  };

  config = mkIf cfg.enable {
    vim.lsp.servers.lake = {
      enable = true;
      cmd = [(getExe' pkgs.lean4 "lake") "serve" "--"];
      root_markers = ["lakefile.lean" "lakefile.toml" "lean-toolchain" ".git"];
    };
  };
}
