{
  lib,
  pkgs,
  config,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDapPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.debugger.nvim-dap.presets.lldb;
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
      vendor.executables.checks = ["lldb-dap"];
      debugger.nvim-dap.adapters.lldb = {
        type = "executable";
        command = getVendorExe' pkgs.lldb "lldb-dap";
      };
    };
  };
}
