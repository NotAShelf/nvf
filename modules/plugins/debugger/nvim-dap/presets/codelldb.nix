{
  lib,
  pkgs,
  config,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkDapPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.debugger.nvim-dap.presets.codelldb;
  tool = mkVendorTool {
    package = pkgs.vscode-extensions.vadimcn.vscode-lldb.adapter;
    executable = "codelldb";
  };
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
      vendor.executables.tools = [tool];
      debugger.nvim-dap.adapters.codelldb = {
        type = "server";
        port = "\${port}";
        executable = {
          command = tool.command;
          args = ["--port" "\${port}"];
        };
      };
    };
  };
}
