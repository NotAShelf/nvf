{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.meta) getExe';

  cfg = config.vim.lsp.presets.leanls;
in {
  options.vim.lsp.presets.leanls = {
    enable = mkLspPresetEnableOption {
      option = "leanls";
      display = "Lean";
      defaultFiletypes = ["lean"];
    };
  };

  config = mkIf cfg.enable {
    vim.lsp.servers.leanls = {
      enable = true;
      cmd = [(getExe' pkgs.lean4 "lake") "serve" "--"];
      root_markers = ["lakefile.lean" "lakefile.toml" "lean-toolchain" ".git"];
    };
  };
}
