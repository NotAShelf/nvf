{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.vtsls;

  tool = mkVendorTool {package = pkgs.vtsls;};
in {
  options.vim.lsp.presets.vtsls = {
    enable = mkLspPresetEnableOption {
      option = "vtsls";
      display = "Vue.js Typescript";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.vtsls = {
        enable = true;
        cmd = [tool.command "--stdio"];
        root_markers = [".git" "tsconfig.json" "package.json"];
        settings = {
          vtsls = {
            tsserver.globalPlugins = [
              {
                name = "@vue/typescript-plugin";
                location = "${pkgs.vue-language-server}/lib/language-tools/packages/language-server";
                languages = ["vue"];
                configNamespace = "typescript";
              }
            ];
          };
        };
        capabilities.semanticTokensProvider = false;
      };
    };
  };
}
