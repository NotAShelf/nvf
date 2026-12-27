{
  lib,
  pkgs,
  config,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDapPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.debugger.nvim-dap.presets.xdebug;
  tool = mkVendorTool {package = pkgs.nodejs;};
in {
  options.vim.debugger.nvim-dap.presets.xdebug = {
    enable = mkDapPresetEnableOption {
      option = "xdebug";
      display = "Xdebug";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      debugger.nvim-dap.adapters.xdebug = {
        type = "executable";
        command = tool.command;
        args = [
          "${pkgs.vscode-extensions.xdebug.php-debug}/share/vscode/extensions/xdebug.php-debug/out/phpDebug.js"
        ];
      };
    };
  };
}
