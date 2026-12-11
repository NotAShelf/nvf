{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.gitlab-ci-ls;
in {
  options.vim.lsp.presets.gitlab-ci-ls = {
    enable = mkLspPresetEnableOption {
      option = "gitlab-ci-ls";
      display = "GitLab CI";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.gitlab-ci-ls.meta.mainProgram];
      lsp.servers.gitlab-ci-ls = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.gitlab-ci-ls)];
        root_markers = [".git" ".gitlab"];
      };
    };
  };
}
