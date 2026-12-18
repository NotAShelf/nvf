{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.csharpier;
in {
  options.vim.formatter.conform-nvim.presets.csharpier = {
    enable = mkFormatterPresetEnableOption {
      option = "csharpier";
      display = "CSharpier";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.csharpier.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.csharpier = {
        command = getVendorExe config pkgs pkgs.csharpier;
        stdin = true;
        args = ["format"];
      };
    };
  };
}
