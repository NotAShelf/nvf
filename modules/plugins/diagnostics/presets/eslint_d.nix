{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDiagnosticsPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.diagnostics.presets.eslint_d;
  tool = mkVendorTool {package = pkgs.eslint_d;};
in {
  options.vim.diagnostics.presets.eslint_d = {
    enable = mkDiagnosticsPresetEnableOption {
      option = "eslint_d";
      display = "Eslint Daemon";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      diagnostics.nvim-lint.linters.eslint_d = {
        cmd = tool.command;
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
