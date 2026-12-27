{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.taplo;
  tool = mkVendorTool {package = pkgs.taplo;};
in {
  options.vim.diagnostics.presets.taplo = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "taplo";
      display = "Taplo";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.taplo = {
        cmd = tool.command;
        args = ["lint"];
      };
    };
  };
}
