{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.powershell-editor-services;

  tool = mkVendorTool {package = pkgs.powershell-editor-services;};
in {
  options.vim.lsp.presets.powershell-editor-services = {
    enable = mkLspPresetEnableOption {
      option = "powershell-editor-services";
      display = "PowerShell Editor Services";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.powershell-editor-services = {
        enable = true;
        cmd = [tool.command "-LogLevel" "Error" "-Stdio"];
        root_markers = [".git"];
      };
    };
  };
}
