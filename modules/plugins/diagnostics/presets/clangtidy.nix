{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.clangtidy;
  tool = mkVendorTool {
    package = pkgs.clang-tools;
    executable = "clang-tidy";
  };
in {
  options.vim.diagnostics.presets.clangtidy = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "clangtidy";
      display = "Clang-Tidy";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.clangtidy.cmd = tool.command;
    };
  };
}
