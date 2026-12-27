{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.beancount-language-server;

  # Wrap the language server to ensure 'bean-check' and 'bean-format'
  # from 'pkgs.beancount' are in the PATH when the server runs.
  tool = mkVendorTool {
    package = pkgs.symlinkJoin {
      name = "beancount-language-server-wrapped";
      paths = [pkgs.beancount-language-server];
      buildInputs = [pkgs.makeBinaryWrapper];
      # Suffix PATH to let the user's beancount take precedence.
      postBuild = ''
        wrapProgram $out/bin/beancount-language-server \
          --suffix PATH : ${pkgs.beancount}/bin
      '';
    };
    executable = "beancount-language-server";
  };
  beanCheck = mkVendorTool {
    package = pkgs.beancount;
    executable = "bean-check";
  };
in {
  options.vim.lsp.presets.beancount-language-server = {
    enable = mkLspPresetEnableOption {
      option = "beancount-language-server";
      display = "Beancount";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool beanCheck];
      lsp.servers.beancount-language-server = {
        enable = true;
        root_markers = [".git"];
        cmd = [tool.command];
      };
    };
  };
}
