{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.php-cs-fixer;
  tool = mkVendorTool {package = pkgs.php85Packages.php-cs-fixer;};
in {
  options.vim.formatter.conform-nvim.presets.php-cs-fixer = {
    enable = mkFormatterPresetEnableOption {
      option = "php-cs-fixer";
      display = "PHP Coding Standards Fixer";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.php-cs-fixer = {
        command = tool.command;
        stdin = false;
        args = ["fix" "$FILENAME"];
      };
    };
  };
}
