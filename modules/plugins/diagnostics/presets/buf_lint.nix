{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.buf_lint;
  tool = mkVendorTool {package = pkgs.buf;};
in {
  options.vim.diagnostics.presets.buf_lint = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "buf_lint";
      display = "Buf";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.buf_lint = {
        cmd = tool.command;
      };
    };
  };
}
