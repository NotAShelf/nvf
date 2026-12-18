{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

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
    vim = {
      vendor.executables.checks = ["lake"];
      lsp.servers.lake = {
        enable = true;
        cmd = [(getVendorExe' config pkgs pkgs.lean4 "lake") "serve" "--"];
        root_markers = ["lakefile.lean" "lakefile.toml" "lean-toolchain" ".git"];
      };
    };
  };
}
