{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.formatter.conform-nvim.presets.emacs;
  tool = mkVendorTool {package = pkgs.emacs-nox;};
in {
  options.vim.formatter.conform-nvim.presets.emacs = {
    enable = mkFormatterPresetEnableOption {
      option = "emacs";
      display = "Emacs";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      formatter.conform-nvim.setupOpts.formatters.emacs = {
        command = tool.command;
        args = [
          "--batch"
          "--eval"
          # elisp
          ''
            (let ((file (car command-line-args-left)))
              (with-current-buffer (find-file-noselect file)
                (lisp-mode)
                (indent-region (point-min) (point-max))
                (save-buffer)))
          ''
          "$FILENAME"
        ];
        stdin = false;
      };
    };
  };
}
