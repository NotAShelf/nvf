{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.markdownlint-cli2;
in {
  options.vim.diagnostics.presets.markdownlint-cli2 = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "markdownlint-cli2";
      display = "Markdownlint CLI 2";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.markdownlint-cli2.meta.mainProgram];
      diagnostics.nvim-lint.linters.markdownlint-cli2.cmd = getVendorExe config pkgs pkgs.markdownlint-cli2;
    };
  };
}
