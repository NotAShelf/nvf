{
  config,
  lib,
  options,
  ...
}: let
  inherit (lib.attrsets) attrNames attrValues filterAttrs genAttrs mapAttrs mapAttrsToList optionalAttrs recursiveUpdate;
  inherit (lib.generators) mkLuaInline;
  inherit (lib.lists) any foldl' head optional;
  inherit (lib.modules) mkDefault mkIf mkMerge mkOptionDefault;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.strings) concatStringsSep hasPrefix optionalString;
  inherit (lib.types) bool enum lines nullOr;
  inherit (lib.nvim.dag) entryBefore;
  inherit (lib.nvim.lua) isLuaInline;
  inherit (lib.nvim.types) hexColor mkPluginSetupOption;

  cfg = config.vim.theme;
  supportedThemes = import ./supported-themes.nix {inherit lib;};

  numbers = ["0" "1" "2" "3" "4" "5" "6" "7" "8" "9" "A" "B" "C" "D" "E" "F"];
  base16Options = genAttrs (map (n: "base0${n}") numbers) (name:
    mkOption {
      description = "The ${name} color to use";
      type = hexColor;
      apply = v:
        if hasPrefix "#" v
        then v
        else "#${v}";
    });

  # Names match the integration modules shipped by each theme, except for
  # those applied through other nvf options at the end of this file.
  supportedIntegrations = {
    catppuccin = ["aerial" "alpha" "blink_cmp" "bufferline" "cmp" "dap" "dap_ui" "dashboard" "diffview" "fidget" "flash" "gitsigns" "grug_far" "harpoon" "hop" "indent_blankline" "leap" "lsp_saga" "lsp_trouble" "lualine" "mini" "navic" "neogit" "neotree" "noice" "notify" "nvim_surround" "nvimtree" "telescope" "treesitter_context" "ufo" "which_key"];
    tokyonight = ["aerial" "alpha" "blink" "bufferline" "cmp" "copilot" "dap" "dashboard" "flash" "gitsigns" "grug-far" "hop" "indent-blankline" "leap" "lspsaga" "lualine" "navic" "neo-tree" "neogit" "noice" "notify" "nvim-tree" "snacks" "supermaven" "telescope" "treesitter-context" "trouble" "which-key"];
    solarized-osaka = ["alpha" "blink" "bufferline" "cmp" "dashboard" "flash" "gitsigns" "hop" "indent-blankline" "leap" "lspsaga" "navic" "neo-tree" "neogit" "noice" "notify" "nvim-tree" "snacks" "telescope" "treesitter-context" "trouble" "which-key"];
  };
  enabledIntegrations = theme: filterAttrs (_: integration: integration.enable) cfg.${theme}.integrations;

  # Tokyonight and its derivatives enable every integration by default.
  pluginIntegrations = theme: {
    plugins =
      optionalAttrs (!usesLegacyOptions) {
        all = false;
        auto = false;
      }
      // mapAttrs (_: _: true) (enabledIntegrations theme);
  };
  integrationOpts = {
    catppuccin.integrations = mapAttrs (_: _: {enabled = true;}) (enabledIntegrations "catppuccin");
    tokyonight = pluginIntegrations "tokyonight";
    solarized-osaka = pluginIntegrations "solarized-osaka";
  };

  enabledThemes = filterAttrs (_: theme: theme.enable) cfg.themes;
  usesLegacyOptions = enabledThemes == {};

  # Maps the name of each loaded theme to its user configuration.
  themes =
    if usesLegacyOptions
    then {
      ${cfg.name} =
        if cfg.name == "base16" || cfg.name == "mini-base16"
        then cfg.base16-colors // {inherit (cfg) transparent;}
        else filterAttrs (_: v: v != null) {inherit (cfg) style transparent;};
    }
    else mapAttrs (_: theme: theme.setupOpts) enabledThemes;
  activeTheme =
    if usesLegacyOptions
    then cfg.name
    else cfg.default;

  renderTheme = name: userOpts: let
    theme = supportedThemes.${name};
    args = {
      style = userOpts.style or (head theme.styles);
      transparent = userOpts.transparent or false;
    };
    opts =
      if isLuaInline userOpts
      then userOpts
      else
        foldl' recursiveUpdate (theme.setupOpts args) [
          (integrationOpts.${name} or {})
          (removeAttrs userOpts ["style" "transparent"])
        ];
  in {
    setup = theme.setup opts;
    load = theme.load (args // {inherit opts;});
  };
  renderedThemes = mapAttrs renderTheme themes;
in {
  options.vim.theme =
    {
      enable = mkEnableOption "theming";

      default = mkOption {
        type = nullOr (enum (attrNames supportedThemes));
        default = null;
        example = "catppuccin";
        description = ''
          Theme to activate on startup, which must be enabled in
          {option}`vim.theme.themes`. If `null`, enabled themes are set up but
          none of them is activated.
        '';
      };

      themes =
        mapAttrs (name: _: {
          enable = mkEnableOption "the ${name} theme";
          setupOpts = mkPluginSetupOption name {};
        })
        supportedThemes;

      extraConfig = mkOption {
        type = lines;
        default = "";
        description = "Additional Lua configuration to add before setup";
      };

      # Legacy options, used only while no theme is enabled in `themes`.
      name = mkOption {
        type = enum (attrNames supportedThemes);
        default = "onedark";
        description = ''
          Legacy option, use {option}`vim.theme.themes` and
          {option}`vim.theme.default` instead.

          Setting the theme to "base16" enables base16 theming and
          requires all of the colors in {option}`vim.theme.base16-colors` to be set.
        '';
      };

      style = mkOption {
        type = nullOr (enum supportedThemes.${cfg.name}.styles);
        default = null;
        description = ''
          Legacy option, use {option}`vim.theme.themes` instead.

          Specific style for theme if it supports it. If `null`, the default
          style of the theme is used.
        '';
      };

      transparent = mkOption {
        type = bool;
        default = false;
        description = ''
          Legacy option, use {option}`vim.theme.themes` instead.

          Whether or not transparency should be enabled. Has no effect for
          themes that do not support transparency.
        '';
      };

      base16-colors = base16Options;
    }
    // mapAttrs (theme: names: {
      integrations = genAttrs names (name: {
        enable = mkEnableOption "the ${theme} integration for ${name}";
      });
    })
    supportedIntegrations;

  config = mkIf cfg.enable (mkMerge [
    {
      assertions =
        [
          {
            assertion = cfg.default == null || cfg.themes.${cfg.default}.enable;
            message = "`vim.theme.default` is set to '${toString cfg.default}', but `vim.theme.themes.${toString cfg.default}.enable` is false.";
          }
        ]
        ++ mapAttrsToList (theme: _: {
          assertion = enabledIntegrations theme == {} || activeTheme == theme;
          message = "`vim.theme.${theme}.integrations` requires '${theme}' to be the default theme.";
        })
        supportedIntegrations;

      warnings =
        optional
        (usesLegacyOptions && any (name: options.vim.theme.${name}.highestPrio < (mkOptionDefault null).priority) ["name" "style" "transparent"])
        ''
          `vim.theme.name`, `vim.theme.style` and `vim.theme.transparent` are deprecated.
          Please use `vim.theme.themes` and `vim.theme.default` instead.
        '';

      vim = {
        startPlugins = attrNames themes;

        luaConfigRC.theme = entryBefore ["pluginConfigs" "lazyConfigs"] ''
          ${cfg.extraConfig}
          ${concatStringsSep "\n" (map (theme: theme.setup) (attrValues renderedThemes))}
          ${optionalString (activeTheme != null) renderedThemes.${activeTheme}.load}
        '';
      };
    }

    # Integrations that used to be implied by the legacy options.
    (mkIf (usesLegacyOptions && cfg.name == "catppuccin") {
      vim.theme.catppuccin.integrations =
        genAttrs ["alpha" "bufferline" "fidget" "gitsigns" "hop" "leap" "lsp_saga" "navic" "noice" "notify" "nvimtree" "telescope" "treesitter_context" "which_key"]
        (_: {enable = mkDefault true;});
    })

    (mkIf cfg.catppuccin.integrations.lualine.enable {
      vim.statusline.lualine.setupOpts.options.theme = mkDefault "catppuccin-nvim";
    })
    (mkIf cfg.tokyonight.integrations.lualine.enable {
      vim.statusline.lualine.setupOpts.options.theme = mkDefault "tokyonight";
    })
    (mkIf cfg.catppuccin.integrations.bufferline.enable {
      vim.tabline.nvimBufferline.setupOpts.highlights = mkDefault (mkLuaInline ''
        require("catppuccin.special.bufferline").get_theme()
      '');
    })
    (mkIf cfg.catppuccin.integrations.lsp_saga.enable {
      vim.lsp.lspsaga.setupOpts.ui.kind = mkDefault (mkLuaInline ''
        require("catppuccin.groups.integrations.lsp_saga").custom_kind()
      '');
    })
    (mkIf cfg.catppuccin.integrations.fidget.enable {
      vim.visuals.fidget-nvim.setupOpts.notification.window.winblend = mkDefault 0;
    })
  ]);
}
