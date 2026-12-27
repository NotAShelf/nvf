{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.jls;

  tool = mkVendorTool {package = inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.jls;};
in {
  options.vim.lsp.presets.jls = {
    enable = mkLspPresetEnableOption {
      option = "jls";
      display = "NeoVim Java";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.jls = {
        enable = true;
        cmd = [tool.command];
        root_markers = [
          ".git"
          ".java-version"
          "pom.xml"
          "build.xml"
          "build.gradle"
          "build.gradle.kts"
          "settings.gradle"
          "settings.gradle.kts"
        ];
      };
    };
  };
}
