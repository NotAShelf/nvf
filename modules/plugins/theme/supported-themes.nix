{lib}: let
  inherit (lib.attrsets) mapAttrs mapCartesianProduct;
  inherit (lib.lists) findFirst;
  inherit (lib.strings) concatStringsSep optionalString splitString;
  inherit (lib.trivial) warnIf;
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

  # Setup for themes that read their options from prefixed global variables.
  setGlobals = prefix: opts: ''
    for name, value in pairs(${toLuaObject opts}) do
      vim.g["${prefix}_" .. name] = value
    end
  '';

  # Transparency for themes that do not support it. `nvim_set_hl` replaces the
  # whole group, so the remaining attributes have to be carried over.
  clearBackgrounds = ''
    for _, group in ipairs({
      "Normal", "NormalNC", "NormalFloat", "FloatBorder", "EndOfBuffer",
      "LineNr", "LineNrAbove", "LineNrBelow", "SignColumn", "FoldColumn",
      "NvimTreeNormal",
    }) do
      local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
      if next(hl) then
        hl.bg = nil
        hl.ctermbg = nil
        vim.api.nvim_set_hl(0, group, hl)
      end
    end
  '';
in
  mapAttrs mkTheme {
    base16 = {
      setup = _: "";
      load = {
        opts,
        transparent,
        ...
      }: ''
        require('base16-colorscheme').setup(${toLuaObject opts})
        ${optionalString transparent clearBackgrounds}
      '';
    };

    mini-base16 = {
      setup = _: "";
      load = {
        opts,
        transparent,
        ...
      }: ''
        require('mini.base16').setup({ palette = ${toLuaObject opts} })
        ${optionalString transparent clearBackgrounds}
      '';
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
        ${optionalString transparent clearBackgrounds}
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
      setupOpts = {
        style,
        transparent,
      }: {
        background = style;
        transparent_background =
          if transparent
          then 1
          else 0;
      };
      setup = setGlobals "everforest";
    };

    mellow = {
      setupOpts = {transparent, ...}: {inherit transparent;};
      setup = setGlobals "mellow";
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
