{
  config,
  lib,
  ...
}:
let
  inherit (lib.types)
    either
    listOf
    str
    submodule
    enum
    ;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.nvim.types) mkPluginSetupOption;
  inherit (lib.types) package;
  mkMappingOption = config.vim.lib.mkMappingOption "Smart Splits";

  officialBackends = [
    "smart-splits-backend-zellij-lua"
    # "smart-splits-backend-zellij-rs" currently unstable and throw errors
    "smart-splits-backend-tmux-lua"
    "smart-splits-backend-ghostty"
    "smart-splits-backend-tmux"
    "smart-splits-backend-kitty"
    "smart-splits-backend-wezterm"
  ];
in
{
  options.vim.utility.smart-splits = {
    enable = mkEnableOption ''
      smart-splits.nvim, a Neovim plugin for smart,
      seamless, directional navigation and resizing of splits.

      Supports tmux, Wezterm, Kitty, Ghostty (MacOS), Zellij,... multiplexer integrations.
    '';

    setupOpts = mkPluginSetupOption "smart-splits" { };

    backends = mkOption {
      default = [ ];
      description = ''
        List of backends for smart-splits.nvim, which will be checked in order for availability. The first available backend will be used.
        See [smart-splits.nvim](https://github.com/smart-splits-nvim/smart-splits.nvim#backends) for list of available backends.'';
      type = listOf (
        submodule (
          { config, ... }: {
            options = {
              package = mkOption {
                type = either (enum officialBackends) package;
                description = "Backend name";
              };
              setupOpts = mkPluginSetupOption (lib.strings.removePrefix "smart-splits-" config.name) { };
            };
          }
        )
      );
      example = officialBackends;
    };

    keymaps = {
      resize_left = mkMappingOption "Resize Window/Pane Left" "<A-h>";
      resize_down = mkMappingOption "Resize Window/Pane Down" "<A-j>";
      resize_up = mkMappingOption "Resize Window/Pane Up" "<A-k>";
      resize_right = mkMappingOption "Resize Window/Pane Right" "<A-l>";
      move_cursor_left = mkMappingOption "Focus Window/Pane on the Left" "<C-h>";
      move_cursor_down = mkMappingOption "Focus Window/Pane Below" "<C-j>";
      move_cursor_up = mkMappingOption "Focus Window/Pane Above" "<C-k>";
      move_cursor_right = mkMappingOption "Focus Window/Pane on the Right" "<C-l>";
      move_cursor_previous = mkMappingOption "Focus Previous Window/Pane" "<C-\\>";
      swap_buf_left = mkMappingOption "Swap Buffer Left" "<leader><leader>h";
      swap_buf_down = mkMappingOption "Swap Buffer Down" "<leader><leader>j";
      swap_buf_up = mkMappingOption "Swap Buffer Up" "<leader><leader>k";
      swap_buf_right = mkMappingOption "Swap Buffer Right" "<leader><leader>l";
    };
  };
}
