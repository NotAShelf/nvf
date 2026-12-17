{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.diagnostics.presets.clangtidy;
in {
  options.vim.diagnostics.presets.clangtidy = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "clangtidy";
      display = "Clang-Tidy";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["clang-tidy"];
      diagnostics.nvim-lint.linters.clangtidy.cmd = getVendorExe' config pkgs pkgs.clang-tools "clang-tidy";
    };
  };
}
