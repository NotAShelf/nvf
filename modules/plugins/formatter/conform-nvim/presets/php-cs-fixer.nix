{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets.php-cs-fixer;
in {
  options.vim.formatter.conform-nvim.presets.php-cs-fixer = {
    enable = mkFormatterPresetEnableOption {
      option = "php-cs-fixer";
      display = "PHP Coding Standards Fixer";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.php85Packages.php-cs-fixer.meta.mainProgram];
      formatter.conform-nvim.setupOpts.formatters.php-cs-fixer = {
        command = getVendorExe config pkgs pkgs.php85Packages.php-cs-fixer;
        stdin = false;
        args = ["fix" "$FILENAME"];
      };
    };
  };
}
