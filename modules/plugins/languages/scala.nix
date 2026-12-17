{
  config,
  pkgs,
  lib,
  ...
}: let
  inherit (lib.generators) mkLuaInline;
  inherit (lib.modules) mkIf mkMerge;
  inherit (lib.nvim.lua) toLuaObject;
  inherit (lib.nvim.types) mkGrammarOption mkPluginSetupOption;
  inherit (lib.options) mkOption mkEnableOption literalExpression;
  inherit (lib.strings) optionalString;
  inherit (lib.lists) optional;
  inherit (lib.types) attrsOf anything bool listOf str;
  inherit (lib.meta) getExe;
  mkMappingOption = config.vim.lib.mkMappingOption "Metals";

  listCommandsAction =
    if config.vim.telescope.enable
    then ''require("telescope").extensions.metals.commands''
    else ''require("metals").commands'';

  cfg = config.vim.languages.scala;
  metalsCfg = cfg.extensions.nvim-metals;

  javaLspEnabled = config.vim.languages.java.enable && config.vim.languages.java.lsp.enable;
  usingDap = config.vim.debugger.nvim-dap.enable && cfg.dap.enable;
  usingLualine = config.vim.statusline.lualine.enable;
in {
  options.vim.languages.scala = {
    enable = mkEnableOption "Scala language support";

    treesitter = {
      enable =
        mkEnableOption "Scala treesitter"
        // {
          default = config.vim.languages.enableTreesitter;
          defaultText = literalExpression "config.vim.languages.enableTreesitter";
        };
      package = mkGrammarOption pkgs "scala";
    };

    lsp = {
      enable =
        mkEnableOption "Scala LSP support (nvim-metals)"
        // {
          default = config.vim.lsp.enable;
          defaultText = literalExpression "config.vim.lsp.enable";
        };
    };

    dap = {
      enable = mkEnableOption "Scala Debug Adapter support (nvim-metals)." // {default = config.vim.languages.enableDAP;};
    };

    fixShortmess = mkOption {
      type = bool;
      description = "Remove the 'F' flag from shortmess to allow messages to be shown. Without doing this, autocommands that deal with filetypes prohibit messages from being shown";
      default = true;
    };

    extensions = {
      nvim-metals = {
        filetypes = mkOption {
          type = listOf str;
          default =
            ["scala" "sbt"]
            ++ optional (!javaLspEnabled) "java";
          defaultText = ''
            "scala" and "sbt". "java" is only included if
            {option}`vim.languages.java.lsp.enable` is false.
          '';
          description = "List of filetypes to attach nvim-metals to.";
        };

        mappings = {
          listCommands = mkMappingOption "List Metals commands" "<localleader>lc";
        };

        setupOpts = mkPluginSetupOption "nvim-metals" {
          on_attach = mkOption {
            default = mkLuaInline ''
              function(client, buf)
                ${optionalString (metalsCfg.mappings.listCommands != null) ''
                vim.keymap.set('n', '${metalsCfg.mappings.listCommands}', ${listCommandsAction}, {buf=buf, desc='Show all Metals commands'})
              ''}
              end
            '';
            defaultText = "Creates nvim-metals keymaps.";
            description = "Function that runs on LSP attach.";
          };

          settings = mkOption {
            type = attrsOf anything;
            description = "Passed to the LSP. See nvim-metals docs.";
            default = {
              metalsBinaryPath = getExe pkgs.metals;
              showImplicitArguments = true;
              showImplicitConversionsAndClasses = true;
              showInferredType = true;
              excludedPackages = [
                "akka.actor.typed.javadsl"
                "com.github.swagger.akka.javadsl"
              ];
            };
          };
        };
      };
    };
  };

  config = mkIf cfg.enable (
    mkMerge [
      (mkIf cfg.treesitter.enable {
        vim.treesitter.enable = true;
        vim.treesitter.grammars = [cfg.treesitter.package];
      })

      (mkIf (cfg.lsp.enable || cfg.dap.enable) {
        vim = {
          lazy.plugins = {
            nvim-metals = {
              package = "nvim-metals";
              ft = metalsCfg.filetypes;
              after = ''
                local metals = require("metals")
                local config = vim.tbl_deep_extend(
                  'force',
                  metals.bare_config(),
                  ${toLuaObject metalsCfg.setupOpts}
                )
                ${optionalString usingLualine "config.init_options.statusBarProvider = 'on'"}
                ${optionalString usingDap "metals.setup_dap()"}
                ${optionalString cfg.fixShortmess ''vim.opt_global.shortmess:remove("F")''}

                local lsp_group = vim.api.nvim_create_augroup('nvf_metals', { clear = true })
                vim.api.nvim_create_autocmd('FileType', {
                    group = lsp_group,
                    pattern = ${toLuaObject metalsCfg.filetypes},
                    callback = function()
                        metals.initialize_or_attach(config)
                    end,
                })
              '';
            };
          };
        };
      })

      (mkIf cfg.dap.enable {
        vim.debugger.nvim-dap.configurations.scala = [
          {
            type = "scala";
            request = "launch";
            name = "RunOrTest";
            metals = {
              runType = "runOrTestFile";
            };
          }
          {
            type = "scala";
            request = "launch";
            name = "Test Target";
            metals = {
              runType = "testTarget";
            };
          }
        ];
      })
    ]
  );
}
