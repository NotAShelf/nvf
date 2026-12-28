{lib, ...}: let
  inherit (lib.modules) mkRemovedOptionModule mkRenamedOptionModule;
  inherit (lib.lists) concatLists;
  inherit (lib.nvim.config) batchRenameOptions;
in {
  imports = concatLists [
    # 2026-07-28
    [
      (mkRenamedOptionModule ["vim" "languages" "json" "treesitter" "json5Package"] ["vim" "languages" "json5" "treesitter" "package"])
      (mkRenamedOptionModule ["vim" "languages" "json" "treesitter" "jsonPackage"] ["vim" "languages" "json" "treesitter" "package"])
    ]

    # 2026-08-07
    [
      (mkRenamedOptionModule ["vim" "languages" "lua" "lsp" "lazydev" "enable"] ["vim" "languages" "lua" "extensions" "lazydev" "enable"])
    ]

    # 2026-08-16
    [
      (mkRemovedOptionModule ["vim" "minimap" "codewindow" "enable"] ''
        Disabled, because it doesn't support tree-sitter main branch.
      '')
    ]

    # 2026-08-16
    [
      (mkRenamedOptionModule ["vim" "ui" "breadcrumbs" "enable"] ["vim" "statusline" "lualine" "integrations" "breadcrumbs" "nvim-navic" "enable"])
      (mkRenamedOptionModule ["vim" "ui" "breadcrumbs" "lualine" "winbar" "enable"] ["vim" "statusline" "lualine" "integrations" "breadcrumbs" "nvim-navic" "enable"])
      (mkRenamedOptionModule ["vim" "ui" "breadcrumbs" "lualine" "winbar" "alwaysRender"] ["vim" "statusline" "lualine" "integrations" "breadcrumbs" "nvim-navic" "alwaysRender"])
      (mkRenamedOptionModule ["vim" "ui" "breadcrumbs" "navbuddy" "enable"] ["vim" "statusline" "lualine" "integrations" "breadcrumbs" "navbuddy" "enable"])
    ]

    # 2026-08-23
    [
      (mkRemovedOptionModule ["vim" "spellcheck" "vim-dirtytalk" "enable"] ''
        Dirtytalk is unmaintained and no longer works.
      '')
    ]

    # 2026-09-04
    (batchRenameOptions
      ["vim" "statusline" "lualine"]
      ["vim" "statusline" "lualine" "setupOpts" "options"]
      {
        theme = "theme";
        componentSeparator = "component_separators";
        sectionSeparator = "section_separators";
        globalStatus = "globalstatus";
        refresh = "refresh";
        alwaysDivideMiddle = "always_divide_middle";
        ignoreFocus = "ignore_focus";
        disabledFiletypes = "disabled_filetypes";
      })
    [
      (mkRemovedOptionModule ["vim" "statusline" "lualine" "activeSection"]
        ''
          Please use `vim.statusline.lualine.setupOpts.sections` instead.
        '')
      (mkRemovedOptionModule ["vim" "statusline" "lualine" "extraActiveSection"]
        ''
          Please use `vim.statusline.lualine.setupOpts.sections` with
          mkOptionDefault and mkAfter instead.
        '')

      (mkRemovedOptionModule ["vim" "statusline" "lualine" "inactiveSection"]
        ''
          Please use `vim.statusline.lualine.setupOpts.inactive_sections`
          instead.
        '')
      (mkRemovedOptionModule ["vim" "statusline" "lualine" "extraInactiveSection"]
        ''
          Please use `vim.statusline.lualine.setupOpts.inactive_sections`
          with mkOptionDefault and mkAfter instead.
        '')
    ]

    [
      (mkRenamedOptionModule ["vim" "statusline" "lualine" "icons" "enable"] ["vim" "statusline" "lualine" "setupOpts" "options" "icons_enabled"])
    ]

    # 2026-10-24
    [
      ({config, ...}: let
        setupOpts = config.vim.languages.csharp.extensions.roslyn-nvim.setupOpts;
      in {
        # `setupOpts` is `luaInline or (open submodule)`, so the old key can't be
        # declared as a removed option. Check the value instead.
        config.assertions = [
          {
            assertion =
              !(
                builtins.isAttrs setupOpts
                && (setupOpts._type or null) != "lua-inline"
                && setupOpts ? extensions
              );
            message = ''
              The option definition `vim.languages.csharp.extensions.roslyn-nvim.setupOpts.extensions` no longer has any effect; please remove it.
              To pass custom Roslyn extensions, override the server command and include one --extension=/path/to/extension.dll argument per extension.

              ```nix
              vim.lsp.servers.roslyn.cmd = lib.mkDefault (with pkgs; [
                (lib.getExe roslyn-ls)
                "--stdio"
                "--extension=/path/to/Roslynator.dll"
              ]);
              ```
            '';
          }
        ];
      })
    ]

    # 2026-11-09
    [
      (
        mkRemovedOptionModule ["vim" "languages" "dart" "flutter-tools" "color"] ''
          Removed by upstream. See upstream docs for migration steps.
        ''
      )
      (mkRenamedOptionModule
        ["vim" "languages" "dart" "flutter-tools" "enable"]
        ["vim" "languages" "dart" "extensions" "flutter-tools" "enable"])
      (mkRenamedOptionModule
        ["vim" "languages" "dart" "flutter-tools" "flutterPackage"]
        ["vim" "languages" "dart" "extensions" "flutter-tools" "setupOpts" "flutter_path"])
    ]

    # 2026-12-17
    [
      (
        mkRenamedOptionModule
        ["vim" "languages" "scala" "lsp" "extraMappings"]
        ["vim" "languages" "scala" "extensions" "nvim-metals" "mappings"]
      )
      (
        mkRenamedOptionModule
        ["vim" "languages" "scala" "lsp" "extraSettings"]
        ["vim" "languages" "scala" "extensions" "nvim-metals" "setupOpts" "settings"]
      )
      (
        mkRemovedOptionModule
        ["vim" "languages" "scala" "dap" "config"]
        ''
          Please use `vim.debugger.nvim-dap.configurations.scala` instead.
        ''
      )
      (
        mkRemovedOptionModule
        ["vim" "languages" "scala" "lsp" "package"]
        ''
          Please use `vim.languages.scala.extensions.nvim-metals.setupOpts.settings.metalsBinaryPath` instead.
        ''
      )
    ]

    # 2026-12-28
    [
      (
        mkRemovedOptionModule
        ["vim" "spellcheck" "programmingWordlist" "enable"]
        "Dirtytalk is unmaintained and no longer works."
      )
    ]
  ];
}
