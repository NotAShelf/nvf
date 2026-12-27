{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.phpactor;

  tool = mkVendorTool {package = pkgs.phpactor;};
in {
  options.vim.lsp.presets.phpactor = {
    enable = mkLspPresetEnableOption {
      option = "phpactor";
      display = "PHPActor";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.phpactor = {
        enable = true;
        cmd = [tool.command "language-server"];
        root_markers = [".git" ".phpactor.json" ".phpactor.yml"];
        workspace_required = true;
      };
    };
  };
}
