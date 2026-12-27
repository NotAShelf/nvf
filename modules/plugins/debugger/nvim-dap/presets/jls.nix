{
  lib,
  pkgs,
  config,
  inputs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDapPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.debugger.nvim-dap.presets.jls;
  tool = mkVendorTool {
    package = inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.jls;
    executable = "jls-dap";
  };
in {
  options.vim.debugger.nvim-dap.presets.jls = {
    enable = mkDapPresetEnableOption {
      option = "jls";
      display = "JLS";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      debugger.nvim-dap.adapters.jls = {
        type = "executable";
        command = tool.command;
      };
    };
  };
}
