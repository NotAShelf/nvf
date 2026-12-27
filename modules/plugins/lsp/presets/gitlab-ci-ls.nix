{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.gitlab-ci-ls;

  tool = mkVendorTool {package = pkgs.gitlab-ci-ls;};
in {
  options.vim.lsp.presets.gitlab-ci-ls = {
    enable = mkLspPresetEnableOption {
      option = "gitlab-ci-ls";
      display = "GitLab CI";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.gitlab-ci-ls = {
        enable = true;
        cmd = [tool.command];
        root_markers = [".git" ".gitlab"];
      };
    };
  };
}
