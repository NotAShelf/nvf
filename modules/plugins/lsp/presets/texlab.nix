{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.texlab;
in {
  options.vim.lsp.presets.texlab = {
    enable = mkLspPresetEnableOption {
      option = "texlab";
      display = "TeXLab";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.texlab.meta.mainProgram];
      lsp.servers.texlab = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.texlab) "run"];
        root_markers = [".git" ".latexmkrc" "latexmkrc" ".texlabroot" "texlabroot" ".texstudio" "Tectonic.toml"];
      };
    };
  };
}
