{
  config,
  lib,
}: let
  inherit (lib.attrsets) mapAttrs mapCartesianProduct;
  inherit (lib.lists) findFirst;
  inherit (lib.strings) concatStringsSep optionalString splitString;
  inherit (lib.trivial) boolToString warnIf;
  inherit (lib.nvim.lua) toLuaObject;

  # - `styles`: supported styles, the first one being the default.
  # - `setupOpts`: plugin options derived from the style and transparency.
  # - `setup`: Lua configuring the theme without activating it.
  # - `load`: Lua activating the theme.
  mkTheme = name: {
    styles ? [],
    setupOpts ? _: {},
    setup ? opts: "require('${name}').setup(${toLuaObject opts})",
    load ? _: "vim.cmd.colorscheme('${name}')",
  }: {
    inherit styles setupOpts setup load;
  };
in
  mapAttrs mkTheme {
    base16 = {
      setup = _: "";
      load = {opts, ...}: "require('base16-colorscheme').setup(${toLuaObject opts})";
    };

    mini-base16 = {
      setup = _: "";
      load = {opts, ...}: "require('mini.base16').setup({ palette = ${toLuaObject opts} })";
    };

    onedark = {
      styles = ["darker" "dark" "cool" "deep" "warm" "warmer"];
      setupOpts = {
        style,
        transparent,
      }: {
        inherit style transparent;
      };
    };

    gruber-darker.styles = ["dark"];

    tokyonight = {
      styles = ["night" "day" "storm" "moon"];
      setupOpts = {transparent, ...}: let
        background =
          if transparent
          then "transparent"
          else "dark";
      in {
        inherit transparent;
        styles = {
          sidebars = background;
          floats = background;
        };
      };
      load = {style, ...}: "vim.cmd.colorscheme('tokyonight-${style}')";
    };

    dracula.setupOpts = {transparent, ...}: {transparent_bg = transparent;};

    catppuccin = {
      styles = ["mocha" "auto" "latte" "frappe" "macchiato"];
      setupOpts = {
        style,
        transparent,
      }: {
        flavour = style;
        transparent_background = transparent;
        float = {inherit transparent;};
        term_colors = true;
        # Detection relies on plugin managers that nvf does not use.
        auto_integrations = false;
      };
    };

    oxocarbon = {
      styles = ["dark" "light"];
      setup = _: "";
      load = {
        style,
        transparent,
        ...
      }: ''
        vim.o.background = "${warnIf (style == "light") "oxocarbon: light theme is not well-supported" style}"
        vim.cmd.colorscheme('oxocarbon')
        ${optionalString transparent ''
          vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
          vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
          vim.api.nvim_set_hl(0, "LineNr", { bg = "none" })
          vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
          ${optionalString config.vim.filetree.nvimTree.enable ''
            vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "none" })
          ''}
        ''}
      '';
    };

    gruvbox = {
      styles = ["dark" "light"];
      setupOpts = {transparent, ...}: {transparent_mode = transparent;};
      load = {style, ...}: ''
        vim.o.background = "${style}"
        vim.cmd.colorscheme('gruvbox')
      '';
    };

    rose-pine = {
      styles = ["main" "moon" "dawn"];
      setupOpts = {
        style,
        transparent,
      }: {
        dark_variant = style;
        styles = {
          bold = false;
          italic = false;
          transparency = transparent;
        };
      };
    };

    nord.setupOpts = {transparent, ...}: {inherit transparent;};

    github = {
      styles = ["dark" "light" "dark_dimmed" "dark_default" "light_default" "dark_high_contrast" "light_high_contrast" "dark_colorblind" "light_colorblind" "dark_tritanopia" "light_tritanopia"];
      setupOpts = {transparent, ...}: {options = {inherit transparent;};};
      setup = opts: "require('github-theme').setup(${toLuaObject opts})";
      load = {style, ...}: "vim.cmd.colorscheme('github_${style}')";
    };

    solarized = let
      # Null keeps the plugin's own default.
      backgrounds = [null "light" "dark"];
      palettes = [null "solarized" "selenized"];
      variants = [null "spring" "summer" "autumn" "winter"];
      detect = values: style: findFirst (part: builtins.elem part values) null (splitString "-" style);
    in {
      # Includes the empty string, which selects the plugin's defaults.
      styles =
        mapCartesianProduct
        ({
          background,
          palette,
          variant,
        }:
          concatStringsSep "-" (builtins.filter (part: part != null) [background palette variant]))
        {
          background = backgrounds;
          palette = palettes;
          variant = variants;
        };
      setupOpts = {
        style,
        transparent,
      }: {
        transparent.enabled = transparent;
        palette = detect palettes style;
        variant = detect variants style;
      };
      load = {style, ...}: let
        background = detect backgrounds style;
      in ''
        ${optionalString (background != null) ''vim.o.background = "${background}"''}
        vim.cmd.colorscheme('solarized')
      '';
    };

    solarized-osaka.setupOpts = {transparent, ...}: {
      inherit transparent;
      styles = {
        comments.italic = false;
        keywords.italic = false;
      };
    };

    everforest = {
      styles = ["medium" "hard" "soft"];
      setup = _: "";
      load = {
        style,
        transparent,
        ...
      }: ''
        vim.g.everforest_background = "${style}"
        vim.g.everforest_transparent_background = ${
          if transparent
          then "1"
          else "0"
        }
        vim.cmd.colorscheme('everforest')
      '';
    };

    mellow = {
      setup = _: "";
      load = {transparent, ...}: ''
        vim.g.mellow_transparent = ${boolToString transparent}
        vim.cmd.colorscheme('mellow')
      '';
    };

    kanagawa = {
      styles = ["wave" "dragon" "lotus"];
      setupOpts = {
        style,
        transparent,
      }: {
        inherit transparent;
        theme = style;
      };
      load = {style, ...}: "vim.cmd.colorscheme('kanagawa-${style}')";
    };
  }
