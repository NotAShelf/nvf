{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.dart;

  tool = mkVendorTool {package = pkgs.dart;};
in {
  options.vim.lsp.presets.dart = {
    enable = mkLspPresetEnableOption {
      option = "dart";
      display = "Dart";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.dart = {
        enable = true;
        cmd = [tool.command "language-server" "--protocol=lsp"];
        root_markers = [".git" "pubspec.yaml"];
        init_options = {
          onlyAnalyzeProjectsWithOpenFiles = true;
          suggestFromUnimportedLibraries = true;
          closingLabels = true;
          outline = true;
          flutterOutline = true;
        };
        settings = {
          dart = {
            completeFunctionCalls = true;
            showTodos = true;
          };
        };
      };
    };
  };
}
