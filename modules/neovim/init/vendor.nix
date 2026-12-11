{
  lib,
  config,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkOption mkEnableOption;
  inherit (lib.types) enum listOf str;
  inherit (lib.generators) mkLuaInline;
  inherit (lib.strings) concatMapStringsSep;

  cfg = config.vim.vendor;
in {
  options.vim.vendor = {
    executables = {
      enable =
        mkEnableOption ''
          vendoring of LSP, DAP, formatter and linter executables.
          When disabled they will be searched in the `PATH`.
        ''
        // {
          default = true;
        };
      variant = mkOption {
        type = enum ["exact" "path"];
        default = "exact";
        description = ''
          - `exact`: pinning to the nix store
          - `path`: vendored version is appended to the `PATH` inside a wrapper, resulting in the vendored version only being the default.
        '';
      };
      checks = mkOption {
        internal = true;
        type = listOf str;
        default = [];
        description = "list of binaries to add to the healthcheck";
      };
    };
  };

  config.vim.healthchecks.nvfVendor = mkIf (!cfg.executables.enable && cfg.executables.checks != []) {
    "NVF Executables" = mkLuaInline (concatMapStringsSep "\n\n" (executable:
      mkLuaInline ''
        if vim.fn.executable("${executable}") == 1 then
          vim.health.ok("${executable} found")
        else
          vim.health.error("${executable} not found")
        end
      '')
    cfg.executables.checks);
  };
}
