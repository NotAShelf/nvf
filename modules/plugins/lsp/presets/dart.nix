{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.dart;
in {
  options.vim.lsp.presets.dart = {
    enable = mkLspPresetEnableOption {
      option = "dart";
      display = "Dart";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.dart.meta.mainProgram];
      lsp.servers.dart = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.dart) "language-server" "--protocol=lsp"];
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
