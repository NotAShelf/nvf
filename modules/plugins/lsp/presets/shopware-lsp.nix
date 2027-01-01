{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.meta) getExe;

  cfg = config.vim.lsp.presets.shopware-lsp;
in {
  options.vim.lsp.presets.shopware-lsp = {
    enable = mkLspPresetEnableOption {
      option = "shopware-lsp";
      display = "Shopware";
    };
  };

  config = mkIf cfg.enable {
    vim.lsp.servers.shopware-lsp = {
      enable = true;
      cmd = [(getExe inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.shopware-lsp)];
      root_markers = [
        # not using `symfony.lock`as we only want to match shopware projects
        # <https://developer.shopware.com/docs/products/tools/cli/configuration.html#lookup-priority>
        ".config/shopware-project.yml"
        ".shopware-project.yaml"
        ".shopware-project.yml"
      ];
      workspace_required = true;
    };
  };
}
