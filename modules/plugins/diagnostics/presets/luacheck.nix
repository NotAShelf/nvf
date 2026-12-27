{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.luacheck;
  tool = mkVendorTool {package = pkgs.luajitPackages.luacheck;};
in {
  options.vim.diagnostics.presets.luacheck = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "luacheck";
      display = "Luacheck";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.luacheck.cmd = tool.command;
    };
  };
}
