{
  lib,
  pkgs,
  config,
  inputs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDapPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe';

  cfg = config.vim.debugger.nvim-dap.presets.jls;
  pkg = inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.jls;
in {
  options.vim.debugger.nvim-dap.presets.jls = {
    enable = mkDapPresetEnableOption {
      option = "jls";
      display = "JLS";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = ["jls-dap"];
      debugger.nvim-dap.adapters.jls = {
        type = "executable";
        command = getVendorExe' pkg "jls-dap";
      };
    };
  };
}
