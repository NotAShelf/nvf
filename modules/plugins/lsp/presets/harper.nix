{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.harper;

  tool = mkVendorTool {package = pkgs.harper;};
  filetypes = [
    # <https://writewithharper.com/docs/integrations/language-server#Supported-Languages>
    "asciidoc"
    "c"
    "clojure"
    "cmake"
    "cpp"
    "cs"
    "daml"
    "dart"
    "elixir"
    "gitcommit"
    "gleam"
    "go"
    "groovy"
    "haskell"
    "html"
    "ink"
    "java"
    "javascript"
    "javascriptreact"
    "jjdescription"
    "kotlin"
    "lhaskell"
    "lua"
    "mail"
    "markdown"
    "nix"
    "org"
    "php"
    "plaintex"
    "ps1"
    "python"
    "r"
    "ruby"
    "rust"
    "scala"
    "sh"
    "solidity"
    "swift"
    "tex"
    "text"
    "toml"
    "typescript"
    "typescriptreact"
    "typst"
    "zig"
  ];
in {
  options.vim.lsp.presets.harper = {
    enable = mkLspPresetEnableOption {
      option = "harper";
      display = "Harper";
      defaultFiletypes = filetypes;
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.harper = {
        enable = true;
        cmd = [tool.command "--stdio"];
        root_markers = [".git" ".harper-dictionary.txt"];
        # Make Harper shut up in the logs, that its key is required, when nothing is configured.
        settings.harper-ls = {};
        inherit filetypes;
      };
    };
  };
}
