{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.vscode-css-language-server;

  tool = mkVendorTool {
    package = pkgs.vscode-langservers-extracted;
    executable = "vscode-css-language-server";
  };
in {
  options.vim.lsp.presets.vscode-css-language-server = {
    enable = mkLspPresetEnableOption {
      option = "vscode-css-language-server";
      display = "VSCode CSS";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.vscode-css-language-server = {
        enable = true;
        cmd = [tool.command "--stdio"];
        root_markers = [".git" "package.json"];
        init_options = {provideFormatter = true;};
        settings = {
          css.validate = true;
          scss.validate = true;
          less.validate = true;
        };
      };
    };
  };
}
