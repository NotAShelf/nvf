{
  config,
  lib,
  options,
  ...
}: let
  inherit (lib.generators) mkLuaInline;
  inherit (lib.modules) mkIf;
  inherit (lib.lists) optional;
  inherit (lib.strings) optionalString;
  inherit (lib.trivial) boolToString;
  inherit (lib.nvim.binds) addDescriptionsToMappings;
  inherit (lib.nvim.dag) entryBefore;
  inherit (lib.nvim.lua) toLuaObject;

  cfg = config.vim.lsp;
  usingNvimCmp = config.vim.autocomplete.nvim-cmp.enable;
  usingBlinkCmp = config.vim.autocomplete.blink-cmp.enable;
  conformCfg = config.vim.formatter.conform-nvim;
  conformFormatOnSave = conformCfg.enable && conformCfg.setupOpts.format_on_save != null;
  formatAction =
    if conformCfg.enable
    then "function() require('conform').format({ lsp_format = 'fallback' }) end"
    else "vim.lsp.buf.format";

  augroup = "nvf_lsp";
  mappingDefinitions = options.vim.lsp.mappings;
  mappings = addDescriptionsToMappings cfg.mappings mappingDefinitions;
  mkBinding = binding: action:
    if binding.value != null
    then "vim.keymap.set('n', ${toLuaObject binding.value}, ${action}, {buffer=bufnr, noremap=true, silent=true, desc=${toLuaObject binding.description}})"
    else "";
in {
  config = mkIf cfg.enable {
    vim = {
      autocomplete.nvim-cmp = mkIf usingNvimCmp {
        sources = {nvim_lsp = "[LSP]";};
        sourcePlugins = ["cmp-nvim-lsp"];
      };

      augroups = [{name = augroup;}];
      autocmds =
        [
          {
            group = augroup;
            event = ["LspAttach"];
            desc = "LSP on-attach add keybinds, enable inlay hints, and other plugin integrations";
            callback = mkLuaInline ''
              function(event)
                local bufnr = event.buf
                local client = vim.lsp.get_client_by_id(event.data.client_id)
                default_on_attach(client, bufnr)

                ${optionalString cfg.inlayHints.enable ''
                if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
                  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }), { bufnr = bufnr })
                end
              ''}
              end
            '';
          }
        ]
        ++ (optional (!conformFormatOnSave) {
          group = augroup;
          event = ["BufWritePre"];
          desc = "LSP on-attach create format on save autocmd";
          callback = mkLuaInline ''
            function(ev)
              if vim.b.nvf_format_save == nil and not vim.g.nvf_format_save then
                return
              elseif vim.b.nvf_format_save == false then
                return
              end

              local bufnr = ev.buf

              ${optionalString cfg.null-ls.enable ''
              -- prefer null_ls formatter
              do
                local clients = vim.lsp.get_clients({
                  bufnr = bufnr,
                  name = "null-ls",
                  method = "textDocument/formatting",
                })
                if clients[1] then
                  vim.lsp.buf.format({ bufnr = bufnr, id = clients[1].id })
                  return
                end
              end
            ''}

              local clients = vim.lsp.get_clients({
                bufnr = bufnr,
                method = "textDocument/formatting",
              })
              if clients[1] then
                vim.lsp.buf.format({ bufnr = bufnr, id = clients[1].id })
              end
            end
          '';
        });

      pluginRC.lsp-setup = entryBefore ["autocmds"] ''
        vim.g.nvf_format_save = ${boolToString cfg.formatOnSave};

        local attach_keymaps = function(client, bufnr)
          ${mkBinding mappings.goToDeclaration "vim.lsp.buf.declaration"}
          ${mkBinding mappings.goToDefinition "vim.lsp.buf.definition"}
          ${mkBinding mappings.goToType "vim.lsp.buf.type_definition"}
          ${mkBinding mappings.listImplementations "vim.lsp.buf.implementation"}
          ${mkBinding mappings.listReferences "vim.lsp.buf.references"}
          ${mkBinding mappings.nextDiagnostic ''
          function()
            vim.diagnostic.jump({
              count = 1,
              on_jump = function(_, bufnr)
                vim.diagnostic.open_float({
                  scope = "cursor",
                  bufnr = bufnr,
                  focus = false,
                })
              end,
            })
          end
        ''}
          ${mkBinding mappings.previousDiagnostic ''
          function()
            vim.diagnostic.jump({
              count = -1,
              on_jump = function(_, bufnr)
                vim.diagnostic.open_float({
                  scope = "cursor",
                  bufnr = bufnr,
                  focus = false,
                })
              end,
            })
          end
        ''}
          ${mkBinding mappings.openDiagnosticFloat "vim.diagnostic.open_float"}
          ${mkBinding mappings.documentHighlight "vim.lsp.buf.document_highlight"}
          ${mkBinding mappings.listDocumentSymbols "vim.lsp.buf.document_symbol"}
          ${mkBinding mappings.addWorkspaceFolder "vim.lsp.buf.add_workspace_folder"}
          ${mkBinding mappings.removeWorkspaceFolder "vim.lsp.buf.remove_workspace_folder"}
          ${mkBinding mappings.listWorkspaceFolders "function() vim.notify(vim.inspect(vim.lsp.buf.list_workspace_folders())) end"}
          ${mkBinding mappings.listWorkspaceSymbols "vim.lsp.buf.workspace_symbol"}
          ${mkBinding mappings.hover "vim.lsp.buf.hover"}
          ${mkBinding mappings.signatureHelp "vim.lsp.buf.signature_help"}
          ${mkBinding mappings.renameSymbol "vim.lsp.buf.rename"}
          ${mkBinding mappings.codeAction "vim.lsp.buf.code_action"}
          ${mkBinding mappings.format formatAction}
          ${mkBinding mappings.toggleFormatOnSave ''
          function()
            if vim.b.nvf_format_save == nil then
              vim.b.nvf_format_save = not vim.g.nvf_format_save
            else
              vim.b.nvf_format_save = not vim.b.nvf_format_save
            end
          end
        ''}
        end

        default_on_attach = function(client, bufnr)
          attach_keymaps(client, bufnr)
        end

        local capabilities = vim.lsp.protocol.make_client_capabilities()
        ${optionalString usingNvimCmp ''
          -- TODO(horriblename): migrate to vim.lsp.config['*']
          -- HACK: copied from cmp-nvim-lsp. If we ever lazy load lspconfig we
          -- should re-evaluate whether we can just use `default_capabilities`
          capabilities = {
            textDocument = {
              completion = {
                dynamicRegistration = false,
                completionItem = {
                  snippetSupport = true,
                  commitCharactersSupport = true,
                  deprecatedSupport = true,
                  preselectSupport = true,
                  tagSupport = {
                    valueSet = {
                      1, -- Deprecated
                    }
                  },
                  insertReplaceSupport = true,
                  resolveSupport = {
                    properties = {
                      "documentation",
                      "detail",
                      "additionalTextEdits",
                      "sortText",
                      "filterText",
                      "insertText",
                      "textEdit",
                      "insertTextFormat",
                      "insertTextMode",
                    },
                  },
                  insertTextModeSupport = {
                    valueSet = {
                      1, -- asIs
                      2, -- adjustIndentation
                    }
                  },
                  labelDetailsSupport = true,
                },
                contextSupport = true,
                insertTextMode = 1,
                completionList = {
                  itemDefaults = {
                    'commitCharacters',
                    'editRange',
                    'insertTextFormat',
                    'insertTextMode',
                    'data',
                  }
                }
              },
            },
          }
        ''}

        ${optionalString usingBlinkCmp ''
          -- HACK: copied from blink.cmp so the plugin can remain lazy-loaded. Biding our
          -- time until dynamic registration comes to save us (i.e. blink v2)
          capabilities = {
            textDocument = {
              completion = {
                completionItem = {
                  snippetSupport = true,
                  commitCharactersSupport = false,
                  documentationFormat = {
                    "markdown",
                    "plaintext",
                  },
                  deprecatedSupport = true,
                  preselectSupport = false,
                  tagSupport = {
                    valueSet = {
                      1, -- Deprecated
                    },
                  },
                  insertReplaceSupport = true,
                  resolveSupport = {
                    properties = {
                      "documentation",
                      "detail",
                      "additionalTextEdits",
                      "command",
                      "data",
                    },
                  },
                  insertTextModeSupport = {
                    valueSet = {
                      1, -- asIs
                    },
                  },
                  labelDetailsSupport = true,
                },
                completionList = {
                  itemDefaults = {
                    "commitCharacters",
                    "editRange",
                    "insertTextFormat",
                    "insertTextMode",
                    "data",
                  },
                },
                contextSupport = true,
                insertTextMode = 1, -- asIs
              },
            },
          }
        ''}
      '';
    };
  };
}
