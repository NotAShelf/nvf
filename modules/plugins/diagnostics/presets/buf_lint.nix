{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.buf_lint;
in {
  options.vim.diagnostics.presets.buf_lint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "buf_lint";
      display = "Buf";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.buf.meta.mainProgram];
      diagnostics.nvim-lint.linters.buf_lint = {
        cmd = getVendorExe config pkgs pkgs.buf;
      };
    };
  };
}
