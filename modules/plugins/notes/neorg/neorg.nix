{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.options) mkPackageOption mkEnableOption;
  inherit (lib.nvim.types) mkPluginSetupOption;
in {
  options.vim.notes.neorg = {
    enable = mkEnableOption ''
      Neorg: An intuitive note-taking and organization tool with a structured nested syntax.
    '';

    setupOpts = mkPluginSetupOption "Neorg" {};

    treesitter = {
      enable = mkEnableOption "Neorg treesitter" // {default = config.vim.languages.enableTreesitter;};
      norgPackage = mkPackageOption pkgs ["norg-meta treesitter"] {
        default = ["tree-sitter-grammars" "tree-sitter-norg"];
      };
      norgMetaPackage = mkPackageOption pkgs ["norg-meta treesitter"] {
        default = ["tree-sitter-grammars" "tree-sitter-norg-meta"];
      };
    };
  };
}
