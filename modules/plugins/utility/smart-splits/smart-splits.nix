{
  config,
  lib,
  ...
}: let
  inherit
    (lib.types)
    either
    listOf
    submodule
    enum
    str
    ;
  inherit (lib.options) mkEnableOption mkOption literalExpression;
  inherit (lib.nvim.types) mkPluginSetupOption luaInline;
  inherit (lib.types) package attrsOf anything;
  mkMappingOption = config.vim.lib.mkMappingOption "Smart Splits";

  officialBackends = [
    "smart-splits-backend-zellij-lua"
    "smart-splits-backend-ghostty"
    "smart-splits-backend-tmux"
    "smart-splits-backend-kitty"
    "smart-splits-backend-wezterm"

    # currently showing errors when moving cursor
    # "smart-splits-backend-zellij-rs"
  ];

  backendsExample = literalExpression ''
    let
      zellij-backend = pkgs.vimUtils.buildVimPlugin {
        pname = "smart-splits-backend-zellij-lua";
        version = "v1.0.0";
        src = pkgs.fetchFromGitHub {
          owner = "smart-splits-nvim";
          repo = "backend-zellij-lua";
          rev = "v1.0.0";
          sha256 = "sha256-QAKX3jHYd2xHjhs8uf44OB04Q+Gl+wXVZOqS09IcRSk=";
        };
      };
    in
    [
      {
        setupModule = "smart-splits-backend-kitty";
        package = "smart-splits-backend-kitty";
      }
      {
        setupModule = "smart-splits-backend-wezterm";
        package = "smart-splits-backend-wezterm";
      }
      {
        setupModule = "smart-splits-backend-tmux";
        package = "smart-splits-backend-tmux";
      }
      {
        setupModule = "smart-splits-backend-zellij-lua";
        package = zellij-backend;
        setupOpts = {
          move_cursor.pane_or_tab = true;
        };
      }
    ];
  '';
in {
  options.vim.utility.smart-splits = {
    enable = mkEnableOption ''
      smart-splits.nvim, a Neovim plugin for smart,
      seamless, directional navigation and resizing of splits.

      Supports tmux, Wezterm, Kitty, Ghostty (MacOS), Zellij,... multiplexer integrations.
    '';

    setupOpts = mkPluginSetupOption "smart-splits" {};

    backends = mkOption {
      default = [];
      description = ''
        List of backends for smart-splits.nvim, which will be checked in order for availability. The first available backend will be used.
        See [smart-splits.nvim](https://github.com/smart-splits-nvim/smart-splits.nvim#backends) for list of backends.'';
      type = listOf (
        submodule (submoduleArgs: {
          options = {
            setupModule = mkOption {
              type = str;
              description = "Lua module to run setup function on.";
            };
            package = mkOption {
              type = either (enum officialBackends) package;
              description = "The package for the backend. Can be a string or a package.";
            };
            setupOpts = mkOption {
              type = either (attrsOf anything) luaInline;
              default = {};
              description = ''
                Options to pass to the setup function of the backend.

                Accepts either an attribute set or a raw Lua expression via
                `lib.mkLuaInline`. When set to a `luaInline` value, the expression
                is passed verbatim as the argument to `setup()`.
              '';
            };
          };
        })
      );
      example = backendsExample;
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
