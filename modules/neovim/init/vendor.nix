{
  lib,
  config,
  ...
}: let
  inherit (lib.generators) mkLuaInline;
  inherit (lib.lists) unique;
  inherit (lib.meta) getExe';
  inherit (lib.modules) mkIf;
  inherit (lib.nvim.lua) toLuaObject;
  inherit (lib.options) mkOption mkEnableOption;
  inherit (lib.types) enum listOf raw;

  cfg = config.vim.vendor.executables;
in {
  options.vim.vendor.executables = {
    enable =
      mkEnableOption ''
        vendoring of LSP, DAP, formatter and linter executables.
        When disabled, they are looked up on `PATH`.
      ''
      // {
        default = true;
      };
    variant = mkOption {
      type = enum ["exact" "path"];
      default = "exact";
      description = ''
        - `exact`: use the executable from the Nix store.
        - `path`: append the vendored version to Neovim's `PATH`, so that
          executables already on `PATH` take precedence.
      '';
    };
    tools = mkOption {
      internal = true;
      type = listOf raw;
      default = [];
      description = "Executables registered by enabled modules, created with `mkVendorTool`.";
    };
  };

  config.vim = {
    lib.mkVendorTool = {
      package,
      executable ? package.meta.mainProgram,
    }: {
      inherit package executable;
      command =
        if cfg.enable && cfg.variant == "exact"
        then getExe' package executable
        else executable;
    };

    extraPackages = mkIf (cfg.enable && cfg.variant == "path") (unique (map (tool: tool.package) cfg.tools));

    healthchecks.nvfVendor = mkIf (!cfg.enable && cfg.tools != []) {
      "NVF Executables" = mkLuaInline ''
        for _, executable in ipairs(${toLuaObject (unique (map (tool: tool.executable) cfg.tools))}) do
          if vim.fn.executable(executable) == 1 then
            vim.health.ok(executable .. " found")
          else
            vim.health.error(executable .. " not found")
          end
        end
      '';
    };
  };
}
