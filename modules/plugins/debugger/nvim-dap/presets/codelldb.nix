{
  lib,
  pkgs,
  config,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDapPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.debugger.nvim-dap.presets.codelldb;
  codelldb = pkgs.vscode-extensions.vadimcn.vscode-lldb.adapter;
in {
  options.vim.debugger.nvim-dap.presets.codelldb = {
    enable = mkDapPresetEnableOption {
      option = "codelldb";
      display = "CodeLLDB";
      extra = "Uses the vadimcn.vscode-lldb extension under the hood.";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.codelldb.meta.mainProgram];
      debugger.nvim-dap.adapters.codelldb = {
        type = "server";
        port = "\${port}";
        executable = {
          command = "${getVendorExe codelldb}/bin/codelldb";
          args = ["--liblldb" "${codelldb}/share/lldb/lib/liblldb.so" "--port" "\${port}"];
        };
      };
    };
  };
}
