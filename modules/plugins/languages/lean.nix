{
  config,
  pkgs,
  lib,
  ...
}: let
  inherit (lib.options) mkOption mkEnableOption literalExpression;
  inherit (lib.modules) mkIf mkMerge;
  inherit (lib.types) enum listOf;
  inherit (lib.attrsets) genAttrs;
  inherit (lib.nvim.types) mkTreesitterGrammarOption;

  cfg = config.vim.languages.lean;

  defaultServers = ["leanls"];
  servers = ["leanls"];
in {
  options.vim.languages.lean = {
    enable = mkEnableOption "Lean language support";

    treesitter = {
      enable =
        mkEnableOption "Lean treesitter"
        // {
          default = config.vim.languages.enableTreesitter;
          defaultText = literalExpression "config.vim.languages.enableTreesitter";
        };
      package = mkTreesitterGrammarOption pkgs "lean";
    };

    lsp = {
      enable =
        mkEnableOption "Lean LSP support"
        // {
          default = config.vim.lsp.enable;
          defaultText = literalExpression "config.vim.lsp.enable";
        };
      servers = mkOption {
        type = listOf (enum servers);
        default = defaultServers;
        description = "Lean LSP server to use";
      };
    };
  };

  config = mkIf cfg.enable (mkMerge [
    (mkIf cfg.treesitter.enable {
      vim.treesitter = {
        enable = true;
        grammars = [cfg.treesitter.package];
      };
    })

    (mkIf cfg.lsp.enable {
      vim.lsp = {
        presets = genAttrs cfg.lsp.servers (_: {enable = true;});
        servers = genAttrs cfg.lsp.servers (_: {
          filetypes = ["lean"];
        });
      };
    })
  ]);
}
