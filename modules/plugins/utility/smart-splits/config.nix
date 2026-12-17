{
  config,
  options,
  lib,
  ...
}: let
  inherit (lib) foldl' mkLuaInline;
  inherit (lib.modules) mkIf;
  inherit (lib.generators) toLua;

  cfg = config.vim.utility.smart-splits;
  inherit (options.vim.utility.smart-splits) keymaps;

  mkSmartSplitKey = act: let
    key = cfg.keymaps.${act};
  in
    lib.optional (key != null) {
      inherit key;
      desc = keymaps.${act}.description;
      action = "function() require('smart-splits').${act}() end";
      mode = "n";
      lua = true;
    };

  backendsList = map ({setupModule, ...}: setupModule) cfg.backends;

  # Fold the backends into lazy plugins configuration, with lazy = true manually enabled
  # We will trigger the loading of these plugins in the `before` option of the main plugin
  backendsLazyOpts =
    foldl' (
      acc: {
        setupModule,
        package,
        setupOpts,
      }:
        acc
        // {
          "${setupModule}" = {
            inherit package setupOpts setupModule;
            lazy = true;
          };
        }
    ) {}
    cfg.backends;

  backendsListRequire = toLua {} (map (backend: mkLuaInline "require('${backend}')") backendsList);
in {
  config = mkIf cfg.enable {
    vim = {
      lazy.plugins =
        backendsLazyOpts
        // {
          smart-splits = {
            package = "smart-splits";
            setupModule = "smart-splits";
            setupOpts =
              {
                mux = {
                  backend = mkLuaInline ''
                    function()
                      return ${backendsListRequire}
                    end
                  '';
                };
              }
              # Default to the specified backends, but allow the user to override
              // cfg.setupOpts;

            # plugin needs to be loaded right after startup so that the multiplexer detects vim running in the pane
            event = ["DeferredUIEnter"];

            before = ''
              require('lz.n').trigger_load(${toLua {} backendsList})
            '';

            keys = lib.flatten [
              (mkSmartSplitKey "resize_left")
              (mkSmartSplitKey "resize_down")
              (mkSmartSplitKey "resize_up")
              (mkSmartSplitKey "resize_right")
              (mkSmartSplitKey "move_cursor_left")
              (mkSmartSplitKey "move_cursor_down")
              (mkSmartSplitKey "move_cursor_up")
              (mkSmartSplitKey "move_cursor_right")
              (mkSmartSplitKey "move_cursor_previous")
              (mkSmartSplitKey "swap_buf_left")
              (mkSmartSplitKey "swap_buf_down")
              (mkSmartSplitKey "swap_buf_up")
              (mkSmartSplitKey "swap_buf_right")
            ];
          };
        };
    };
  };
}
