{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf mkMerge;
  inherit (lib.generators) mkLuaInline;
  inherit (lib.nvim.types) mkFormatterPresetEnableOption;
  inherit (lib.nvim.meta) getVendorExe;

  cfg = config.vim.formatter.conform-nvim.presets;
in {
  options.vim.formatter.conform-nvim.presets = {
    ruff = {
      enable = mkFormatterPresetEnableOption {
        option = "ruff";
        display = "Ruff";
      };
    };
    ruff-fix = {
      enable = mkFormatterPresetEnableOption {
        option = "ruff-fix";
        display = "Ruff";
        extra = "This variant runs automatic linter fixes.";
      };
    };
    ruff-organize-imports = {
      enable = mkFormatterPresetEnableOption {
        option = "ruff-organize-imports";
        display = "Ruff";
        extra = "This variant organizes imports.";
      };
    };
  };

  config = mkIf (cfg.ruff.enable || cfg.ruff-fix.enable || cfg.ruff-organize-imports.enable) (
    mkMerge [
      {
        vim.vendor.executables.checks = [pkgs.ruff.meta.mainProgram];
      }

      (mkIf cfg.ruff.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.ruff = {
          command = getVendorExe config pkgs pkgs.ruff;
          stdin = true;
          args = mkLuaInline ''
            function(self, ctx)
              local style = vim.bo[ctx.buf].expandtab and "'space'" or "'tab'"

              return {
                "format",
                "--config", "indent-width = " .. vim.bo[ctx.buf].shiftwidth,
                "--config", "format.indent-style = " .. style,
                "--force-exclude",
                "--stdin-filename", "$FILENAME",
                "-"
              }
            end
          '';
          range_args = mkLuaInline ''
            function(self, ctx)
              local style = vim.bo[ctx.buf].expandtab and "'space'" or "'tab'"

              return {
                "format",
                "--config", "indent-width = " .. vim.bo[ctx.buf].shiftwidth,
                "--config", "format.indent-style = " .. style,
                "--force-exclude",
                "--range", string.format(
                  "%d:%d-%d:%d",
                  ctx.range.start[1],
                  ctx.range.start[2] + 1,
                  ctx.range["end"][1],
                  ctx.range["end"][2] + 1
                ),
                "--stdin-filename", "$FILENAME",
                "-",
              }
            end
          '';
        };
      })

      (mkIf cfg.ruff-fix.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.ruff-fix = {
          command = getVendorExe config pkgs pkgs.ruff;
          stdin = true;
          args = [
            "check"
            "--fix"
            "--force-exclude"
            "--exit-zero"
            "--no-cache"
            "--stdin-filename"
            "$FILENAME"
            "-"
          ];
        };
      })

      (mkIf cfg.ruff-organize-imports.enable {
        vim.formatter.conform-nvim.setupOpts.formatters.ruff-organize-imports = {
          command = getVendorExe config pkgs pkgs.ruff;
          stdin = true;
          args = [
            "check"
            "--fix"
            "--force-exclude"
            "--select=I001"
            "--exit-zero"
            "--no-cache"
            "--stdin-filename"
            "$FILENAME"
            "-"
          ];
        };
      })
    ]
  );
}
