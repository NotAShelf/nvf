# This is the sample configuration for nvf, aiming to give you a feel of the default options
# while certain plugins are enabled. While it may partially act as one, this is *not* quite
# an overview of nvf's module options. To find a complete and curated list of nvf module
# options, examples, instruction tutorials and more; please visit the online manual.
# https://notashelf.github.io/nvf/options.html
isMaximal: {
  config.vim = {
    viAlias = true;
    vimAlias = true;
    debugMode = {
      enable = false;
      level = 16;
      logFile = "/tmp/nvim.log";
    };

    # vim.opts and vim.options are aliased
    opts.expandtab = true;

    spellcheck = {
      enable = true;
      programmingWordlist.enable = isMaximal;
    };

    lsp = {
      # This must be enabled for the language modules to hook into
      # the LSP API.
      enable = true;

      formatOnSave = true;
      lspkind.enable = false;
      lightbulb.enable = true;
      lspsaga.enable = false;
      trouble.enable = true;
      lspSignature.enable = !isMaximal; # conflicts with blink in maximal
      otter-nvim.enable = isMaximal;
      nvim-docs-view.enable = isMaximal;
      presets.harper.enable = isMaximal;
    };

    debugger = {
      nvim-dap = {
        enable = true;
        ui.enable = true;
      };
    };

    # This section does not include a comprehensive list of available language modules.
    # To list all available language module options, please visit the nvf manual.
    languages = {
      enableFormat = true;
      enableTreesitter = true;
      enableExtraDiagnostics = true;

      # Languages that will be supported in default and maximal configurations.
      nix.enable = true;
      markdown.enable = true;

      # Languages that are enabled in the maximal configuration.
      bash.enable = isMaximal;
      clang.enable = isMaximal;
      cmake.enable = isMaximal;
      css.enable = isMaximal;
      scss.enable = isMaximal;
      html.enable = isMaximal;
      json.enable = isMaximal;
      sql.enable = isMaximal;
      java.enable = isMaximal;
      kotlin.enable = isMaximal;
      typescript.enable = isMaximal;
      go.enable = isMaximal;
      lua.enable = isMaximal;
      zig.enable = isMaximal;
      python.enable = isMaximal;
      typst.enable = isMaximal;
      rust = {
        enable = isMaximal;
        # Can only be enabled if lsp.enable = false
        extensions.rustaceanvim.enable = false;
        extensions.crates-nvim.enable = isMaximal;
      };
      toml.enable = isMaximal;
      xml.enable = isMaximal;
      tex.enable = isMaximal;
      docker.enable = isMaximal;
      env.enable = isMaximal;

      # Language modules that are not as common.
      arduino.enable = false;
      assembly.enable = false;
      astro.enable = false;
      awk.enable = false;
      beancount.enable = false;
      csharp.enable = false;
      dart.enable = false;
      elixir.enable = false;
      fish.enable = false;
      fluent.enable = false;
      fsharp.enable = false;
      gdscript.enable = false;
      gettext.enable = false;
      gleam.enable = false;
      glsl.enable = false;
      haskell.enable = false;
      hcl.enable = false;
      jinja.enable = false;
      jq.enable = false;
      julia.enable = false;
      just.enable = false;
      liquid.enable = false;
      lisp.enable = false;
      make.enable = false;
      nu.enable = false;
      ocaml.enable = false;
      openscad.enable = false;
      pug.enable = false;
      qml.enable = false;
      r.enable = false;
      ruby.enable = false;
      scala.enable = true;
      standard-ml.enable = false;
      svelte.enable = false;
      tera.enable = false;
      tsx.enable = false;
      twig.enable = false;
      vala.enable = false;
      vue.enable = false;
      http.enable = false;
      powershell.enable = false;
      protobuf.enable = false;
      zsh.enable = false;
      graphql.enable = false;

      # Nim LSP is broken on Darwin and therefore
      # should be disabled by default. Users may still enable
      # `vim.languages.nim` to enable it, this does not restrict
      # that.
      # See: <https://github.com/PMunch/nimlsp/issues/178#issue-2128106096>
      nim.enable = false;
    };

    visuals = {
      nvim-scrollbar.enable = isMaximal;
      neoscroll-nvim.enable = false;
      twilight-nvim.enable = false;
      satellite-nvim.enable = false;
      nvim-web-devicons.enable = true;
      nvim-cursorline.enable = true;
      cinnamon-nvim.enable = true;
      fidget-nvim.enable = true;

      highlight-undo.enable = true;
      blink-indent.enable = true;
      indent-blankline.enable = true;

      # Fun
      cellular-automaton.enable = false;
    };

    statusline = {
      lualine = {
        enable = true;

        integrations.breadcrumbs = {
          vanilla.enable = !isMaximal;
          nvim-navic.enable = isMaximal;
          navbuddy.enable = isMaximal;
          lspsaga.enable = false;
        };
      };
    };

    theme = {
      enable = true;
      default = "catppuccin";
      themes.catppuccin = {
        enable = true;
        setupOpts.flavour = "mocha";
      };

      catppuccin.integrations = {
        alpha.enable = isMaximal;
        bufferline.enable = isMaximal;
        fidget.enable = true;
        gitsigns.enable = true;
        hop.enable = isMaximal;
        leap.enable = isMaximal;
        navic.enable = isMaximal;
        noice.enable = true;
        notify.enable = true;
        telescope.enable = true;
        treesitter_context.enable = true;
        which_key.enable = true;
      };
    };

    autopairs.nvim-autopairs.enable = true;

    # nvf provides various autocomplete options. The tried and tested nvim-cmp
    # is enabled in default package, because it does not trigger a build. We
    # enable blink-cmp in maximal because it needs to build its rust fuzzy
    # matcher library.
    autocomplete = {
      nvim-cmp.enable = !isMaximal;
      blink-cmp.enable = isMaximal;
    };

    snippets.luasnip.enable = true;

    filetree = {
      neo-tree = {
        enable = true;
      };
    };

    tabline = {
      nvimBufferline.enable = true;
    };

    treesitter.context.enable = true;

    binds = {
      whichKey.enable = true;
      cheatsheet.enable = true;
    };

    telescope.enable = true;

    git = {
      enable = true;
      gitsigns.enable = true;
      gitsigns.codeActions.enable = false; # throws an annoying debug message
      neogit.enable = isMaximal;
    };

    minimap = {
      minimap-vim.enable = isMaximal;
    };

    dashboard = {
      dashboard-nvim.enable = false;
      alpha.enable = isMaximal;
    };

    notify = {
      nvim-notify.enable = true;
    };

    projects = {
      project-nvim.enable = isMaximal;
    };

    utility = {
      ccc.enable = false;
      smart-paste-nvim.enable = false;
      guess-indent-nvim.enable = false;
      auto-indent-nvim.enable = false;
      vim-wakatime.enable = false;
      diffview-nvim.enable = true;
      yanky-nvim.enable = false;
      qmk-nvim.enable = false; # requires hardware specific options
      icon-picker.enable = isMaximal;
      surround.enable = isMaximal;
      leetcode-nvim.enable = isMaximal;
      multicursors.enable = isMaximal;
      smart-splits.enable = isMaximal;
      undotree.enable = isMaximal;
      nvim-biscuits.enable = isMaximal;
      grug-far-nvim.enable = isMaximal;

      motion = {
        hop.enable = true;
        leap.enable = true;
        precognition.enable = isMaximal;
      };
      images = {
        image-nvim.enable = false;
        img-clip.enable = isMaximal;
      };
    };

    notes = {
      neorg.enable = false;
      orgmode.enable = false;
      todo-comments.enable = true;
    };

    terminal = {
      toggleterm = {
        enable = true;
        lazygit.enable = true;
      };
    };

    ui = {
      borders.enable = true;
      dropbar-nvim.enable = false;
      noice.enable = true;
      colorizer.enable = true;
      modes-nvim.enable = false; # the theme looks terrible with catppuccin
      illuminate.enable = true;
      smartcolumn = {
        enable = true;
        setupOpts.custom_colorcolumn = {
          # this is a freeform module, it's `buftype = int;` for configuring column position
          nix = "110";
          ruby = "120";
          java = "130";
          go = ["90" "130"];
        };
      };
      fastaction.enable = true;
    };

    assistant = {
      chatgpt.enable = false;
      copilot = {
        enable = false;
        cmp.enable = isMaximal;
      };
      codecompanion-nvim.enable = false;
      avante-nvim.enable = isMaximal;
    };

    session = {
      nvim-session-manager.enable = false;
    };

    gestures = {
      gesture-nvim.enable = false;
    };

    comments = {
      comment-nvim.enable = true;
    };

    presence = {
      neocord.enable = false;
      cord-nvim.enable = false;
    };
  };
}
