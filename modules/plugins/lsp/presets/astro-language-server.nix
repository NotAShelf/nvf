{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.types) mkLspPresetEnableOption;
  inherit (lib.generators) mkLuaInline;
  inherit (config.vim.lib) mkVendorTool;

  cfg = config.vim.lsp.presets.astro-language-server;

  tool = mkVendorTool {
    package = pkgs.symlinkJoin {
      name = "astro-ls-wrapper";
      paths = [pkgs.astro-language-server];
      buildInputs = [pkgs.makeBinaryWrapper];
      postBuild = "wrapProgram $out/bin/astro-ls --prefix NODE_PATH : '${pkgs.typescript}/lib/node_modules'";
    };
    executable = "astro-ls";
  };
in {
  options.vim.lsp.presets.astro-language-server = {
    enable = mkLspPresetEnableOption {
      option = "astro-language-server";
      display = "Astro";
    };
  };

  config = mkIf cfg.enable {
    vim = {
      vendor.executables.tools = [tool];
      lsp.servers.astro-language-server = {
        enable = true;
        cmd = [tool.command "--stdio"];
        root_markers = [".git" "package.json" "tsconfig.json" "jsconfig.json"];
        init_options.typescript = {};
        before_init = mkLuaInline ''
          function(_, config)
            if config.init_options and config.init_options.typescript and not config.init_options.typescript.tsdk then
              config.init_options.typescript.tsdk = util.get_typescript_server_path(config.root_dir)
            end
          end
        '';
      };
    };
  };
}
