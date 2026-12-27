{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.solargraph;

  tool = mkVendorTool {package = pkgs.rubyPackages.solargraph;};
in {
  options.vim.lsp.presets.solargraph = {
    enable = mkLspPresetEnableOption {
      option = "solargraph";
      display = "Solargraph";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.solargraph = {
        enable = true;
        cmd = [tool.command "stdio"];
        root_markers = [".git"];
        settings = {
          solargraph = {
            diagnostics = true;
          };
        };
        flags = {
          debounce_text_changes = 150;
        };
        init_options = {
          formatting = true;
        };
      };
    };
  };
}
