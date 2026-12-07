{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.nvim.meta) getVendorExe;
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;

  cfg = config.vim.lsp.presets.beancount-language-server;
in {
  options.vim.lsp.presets.beancount-language-server = {
    enable = mkLspPresetEnableOption {
      option = "beancount-language-server";
      display = "Beancount";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["beancount-language-server"];
      lsp.servers.beancount-language-server = {
        enable = true;
        root_markers = [".git"];
        cmd = [
          # Wrap the language server to ensure 'bean-check' and 'bean-format'
          # from 'pkgs.beancount' are in the PATH when the server runs.
          (getVendorExe config pkgs (
            pkgs.symlinkJoin {
              name = "beancount-language-server-wrapped";
              paths = [pkgs.beancount-language-server];
              meta.mainProgram = "beancount-language-server";
              buildInputs = [pkgs.makeBinaryWrapper];
              postBuild = ''
                wrapProgram $out/bin/beancount-language-server \
                  --suffix PATH : ${pkgs.beancount}/bin
                  # suffix add to path to allow users beancount in PATH to take precedence.
              '';
            }
          ))
        ];
      };
    };
  };
}
