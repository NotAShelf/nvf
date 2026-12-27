{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.haskell-language-server;
  hls = pkgs.haskellPackages.haskell-language-server;

  /*
  Wrap HLS-wrapper so it can find the actual GHC-specific binary.

  HLS binaries are incredibly picky about which GHC version they run against
  -- even failing between two GHC builds with identical version numbers, because one has a newer ABI.

  Because of this, we shouldn't assume our provided HLS version is the right
  one for a given project. Appending to PATH with `--suffix` takes advantage
  of PATH's first-match lookup, so an existing HLS already in
  the user's dev environment is found first and takes precedence over ours.
  This way we provide a useful default without clobbering existing setups.
  */
  tool = mkVendorTool {
    package = pkgs.symlinkJoin {
      name = "haskell-language-server-wrapper";
      paths = [hls];
      buildInputs = [pkgs.makeBinaryWrapper];
      postBuild = ''
        wrapProgram $out/bin/haskell-language-server-wrapper --suffix PATH : ${hls}/bin
      '';
    };
    executable = "haskell-language-server-wrapper";
  };
in {
  options.vim.lsp.presets.haskell-language-server = {
    enable = mkLspPresetEnableOption {
      option = "haskell-language-server";
      display = "Haskell";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.haskell-language-server = {
        enable = true;
        cmd = [tool.command "--lsp"];
        root_markers = ["hie.yaml" "stack.yaml" "cabal.project" "*.cabal" "package.yaml"];
      };
    };
  };
}
