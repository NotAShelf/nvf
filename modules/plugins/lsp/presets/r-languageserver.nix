{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;
  inherit (lib.generators) mkLuaInline;

  cfg = config.vim.lsp.presets.r-languageserver;
in {
  options.vim.lsp.presets.r-languageserver = {
    enable = mkLspPresetEnableOption {
      option = "r-languageserver";
      display = "R";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.rWrapper.meta.mainProgram];
      lsp.servers.r-languageserver = {
        enable = true;
        cmd = [
          (getVendorExe config pkgs (pkgs.rWrapper.override {
            packages = [pkgs.rPackages.languageserver];
          }))
          "--no-echo"
          "-e"
          "languageserver::run()"
        ];
        root_markers = [".git"];
        root_dir = mkLuaInline ''
          function(bufnr, on_dir)
            on_dir(vim.fs.root(bufnr, '.git') or vim.uv.os_homedir())
          end
        '';
      };
    };
  };
}
