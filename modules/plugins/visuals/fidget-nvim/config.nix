{
  config,
  lib,
  ...
}: let
  inherit (lib.modules) mkIf mkDefault;

  cfg = config.vim.visuals.fidget-nvim;
in {
  config = mkIf cfg.enable {
    vim.lazy.plugins.fidget-nvim = {
      package = "fidget-nvim";
      setupModule = "fidget";
      event = "LspAttach";
      # Install the vim.notify override before the first LSP attaches.
      lazy = mkIf cfg.setupOpts.notification.override_vim_notify (mkDefault false); # before the first LSP attaches
      inherit (cfg) setupOpts;
    };
  };
}
