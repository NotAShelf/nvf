{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.generators) mkLuaInline;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.arduino-language-server;

  tool = mkVendorTool {package = pkgs.arduino-language-server;};
  clangd = mkVendorTool {
    package = pkgs.clang-tools;
    executable = "clangd";
  };
  cli = mkVendorTool {package = pkgs.arduino-cli;};
in {
  options.vim.lsp.presets.arduino-language-server = {
    enable = mkLspPresetEnableOption {
      option = "arduino-language-server";
      display = "Arduino";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool clangd cli];
      lsp.servers.arduino-language-server = {
        enable = true;
        cmd = [
          tool.command
          "-clangd"
          clangd.command
          "-cli"
          cli.command
          "-cli-config"
          "$HOME/.arduino15/arduino-cli.yaml"
        ];
        root_dir = mkLuaInline ''
          function(bufnr, on_dir)
            local fname = vim.api.nvim_buf_get_name(bufnr)
            on_dir(util.root_pattern("*.ino")(fname))
          end
        '';
        capabilities = {
          textDocument = {
            semanticTokens = mkLuaInline "vim.NIL";
          };
          workspace = {
            semanticTokens = mkLuaInline "vim.NIL";
          };
        };
      };
    };
  };
}
