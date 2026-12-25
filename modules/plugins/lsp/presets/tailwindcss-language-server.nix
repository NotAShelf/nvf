{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;
  inherit (lib.generators) mkLuaInline;
  inherit (lib.nvim.lua) toLuaObject;

  cfg = config.vim.lsp.presets.tailwindcss-language-server;

  filetypes = [
    # html
    "aspnetcorerazor"
    "astro"
    "astro-markdown"
    "blade"
    "clojure"
    "django-html"
    "htmldjango"
    "edge"
    "eelixir"
    "elixir"
    "ejs"
    "erb"
    "eruby"
    "gohtml"
    "gohtmltmpl"
    "haml"
    "handlebars"
    "hbs"
    "html"
    "htmlangular"
    "html-eex"
    "heex"
    "jade"
    "leaf"
    "liquid"
    "markdown"
    "mustache"
    "njk"
    "nunjucks"
    "php"
    "razor"
    "slim"
    "twig"
    # css
    "css"
    "less"
    "postcss"
    "sass"
    "scss"
    "stylus"
    "sugarss"
    # js
    "javascript"
    "javascriptreact"
    "reason"
    "rescript"
    "typescript"
    "typescriptreact"
    # mixed
    "vue"
    "svelte"
    "templ"
  ];
in {
  options.vim.lsp.presets.tailwindcss-language-server = {
    enable = mkLspPresetEnableOption {
      option = "tailwindcss-language-server";
      display = "Tailwind CSS";
      defaultFiletypes = filetypes;
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.checks = [pkgs.tailwindcss-language-server.meta.mainProgram];
      lsp.servers.tailwindcss-language-server = {
        enable = true;
        cmd = [(getVendorExe config pkgs pkgs.tailwindcss-language-server) "--stdio"];
        root_markers = [".git"];
        inherit filetypes;
        settings = {
          tailwindCSS = {
            validate = true;
            lint = {
              cssConflict = "warning";
              invalidApply = "error";
              invalidScreen = "error";
              invalidVariant = "error";
              invalidConfigPath = "error";
              invalidTailwindDirective = "error";
              recommendedVariantOrder = "warning";
            };
            classAttributes = [
              "class"
              "className"
              "class:list"
              "classList"
              "ngClass"
            ];
            includeLanguages = {
              eelixir = "html-eex";
              elixir = "phoenix-heex";
              eruby = "erb";
              heex = "phoenix-heex";
              htmlangular = "html";
              templ = "html";
            };
          };
        };
        workspace_required = true;
        root_dir = let
          strong = [
            "tailwind.config.js"
            "tailwind.config.cjs"
            "tailwind.config.mjs"
            "tailwind.config.ts"
            "theme/static_src/tailwind.config.js"
            "theme/static_src/tailwind.config.cjs"
            "theme/static_src/tailwind.config.mjs"
            "theme/static_src/tailwind.config.ts"
          ];
          weak = [
            "postcss.config.js"
            "postcss.config.cjs"
            "postcss.config.mjs"
            "postcss.config.ts"
            "theme/static_src/postcss.config.js"
          ];
        in
          mkLuaInline ''
            function(bufnr, on_dir)
              local fname = vim.api.nvim_buf_get_name(bufnr)

              local strong_match = vim.fs.find(${toLuaObject strong}, { path = fname, upward = true })[1]
              if strong_match then
                on_dir(vim.fs.dirname(strong_match))
                return
              end

              local weak_matches = vim.fs.find(${toLuaObject weak}, { path = fname, upward = true, limit = math.huge })
              for _, match in ipairs(weak_matches) do
                local ok, lines = pcall(vim.fn.readfile, match)
                if ok and table.concat(lines, '\n'):find('tailwindcss', 1, true) ~= nil then
                  on_dir(vim.fs.dirname(match))
                  return
                end
              end

              local root_files = {}
              root_files = util.insert_package_json(root_files, 'tailwindcss', fname)
              root_files = util.root_markers_with_field(root_files, { 'mix.lock', 'Gemfile.lock' }, 'tailwind', fname)

              local fallback_match = vim.fs.find(root_files, { path = fname, upward = true })[1]
              if fallback_match then
                on_dir(vim.fs.dirname(fallback_match))
              end
            end
          '';

        before_init = mkLuaInline ''
          function(_, config)
            if not config.settings then
              config.settings = {}
            end
            if not config.settings.editor then
              config.settings.editor = {}
            end
            if not config.settings.editor.tabSize then
              config.settings.editor.tabSize = vim.lsp.util.get_effective_tabstop()
            end
          end
        '';
      };
    };
  };
}
