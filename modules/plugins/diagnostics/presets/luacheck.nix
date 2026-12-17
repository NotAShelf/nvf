{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.luacheck;
in {
  options.vim.diagnostics.presets.luacheck = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "luacheck";
      display = "Luacheck";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.luajitPackages.luacheck.meta.mainProgram];
      diagnostics.nvim-lint.linters.luacheck.cmd = getVendorExe config pkgs pkgs.luajitPackages.luacheck;
    };
  };
}
