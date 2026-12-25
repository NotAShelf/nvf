{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.diagnostics.presets.eslint_d;
in {
  options.vim.diagnostics.presets.eslint_d = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "eslint_d";
      display = "Eslint Daemon";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.eslint_d.meta.mainProgram];
      diagnostics.nvim-lint.linters.eslint_d = {
        cmd = getVendorExe config pkgs pkgs.eslint_d;
        required_files = [
          "eslint.config.js"
          "eslint.config.mjs"
          ".eslintrc"
          ".eslintrc.json"
          ".eslintrc.js"
          ".eslintrc.yml"
        ];
      };
    };
  };
}
