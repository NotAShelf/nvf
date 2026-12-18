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

  cfg = config.vim.lsp.presets.bash-language-server;
in {
  options.vim.lsp.presets.bash-language-server = {
    enable = mkLspPresetEnableOption {
      option = "bash-language-server";
      display = "Bash";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.bash-language-server.meta.mainProgram];
      lsp.servers.bash-language-server = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.bash-language-server) "start"];
        root_markers = [".git"];
        settings = {
          bashIde = {
            globPattern = mkLuaInline "vim.env.GLOB_PATTERN or '*@(.sh|.inc|.bash|.command)'";
          };
        };
      };
    };
  };
}
