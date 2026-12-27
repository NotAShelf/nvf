{
  lib,
  pkgs,
  config,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDapPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.debugger.nvim-dap.presets.lldb;
  tool = mkVendorTool {
    package = pkgs.lldb;
    executable = "lldb-dap";
  };
in {
  options.vim.debugger.nvim-dap.presets.lldb = {
    enable = mkDapPresetEnableOption {
      option = "lldb";
      display = "LLDB";
      extra = "Uses `lldb-dap` under the hood.";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      debugger.nvim-dap.adapters.lldb = {
        type = "executable";
        command = tool.command;
      };
    };
  };
}
