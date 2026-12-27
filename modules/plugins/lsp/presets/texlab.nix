{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.texlab;

  tool = mkVendorTool {package = pkgs.texlab;};
in {
  options.vim.lsp.presets.texlab = {
    enable = mkLspPresetEnableOption {
      option = "texlab";
      display = "TeXLab";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.texlab = {
        enable = true;
        cmd = [tool.command "run"];
        root_markers = [".git" ".latexmkrc" "latexmkrc" ".texlabroot" "texlabroot" ".texstudio" "Tectonic.toml"];
      };
    };
  };
}
