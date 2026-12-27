{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf mkMerge;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets;
  tool = mkVendorTool {package = pkgs.mago;};
in {
  options.vim.diagnostics.presets = {
    mago_lint.enable = mkDiagnosticsPresetEnableOption {
      option = "mago";
      display = "Mago";
      extra = "Only the linter. use `mago_analyze` for the full results.";
    };
    mago_analyze.enable = mkDiagnosticsPresetEnableOption {
      option = "mago";
      display = "Mago";
      extra = "Slower, but full analysis. use `mago_lint` for faster, but less precise results.";
    };
  };

  config = mkIf (cfg.mago_lint.enable || cfg.mago_analyze.enable) (
    mkMerge [
      {
        vim.vendor.executables.tools = [tool];
      }

      (mkIf cfg.mago_lint.enable {
        vim.diagnostics.nvim-lint.linters.mago_lint.cmd = tool.command;
      })

      (mkIf cfg.mago_analyze.enable {
        vim.diagnostics.nvim-lint.linters.mago_analyze.cmd = tool.command;
      })
    ]
  );
}
