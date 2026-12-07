{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.lsp.presets.stimulus-language-server;
in {
  options.vim.lsp.presets.stimulus-language-server = {
    enable = mkLspPresetEnableOption {
      option = "stimulus-language-server";
      display = "Stimulus";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.stimulus-language-server.meta.mainProgram];
      lsp.servers.stimulus-language-server = {
        enable = true;
        cmd = [(getVendorExe config pkgs inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.stimulus-language-server) "--stdio"];
        root_markers = [".git"];
        workspace_required = true;
      };
    };
  };
}
