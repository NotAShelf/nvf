{
  pkgs,
  self,
  system,
  ...
}: {
  vendor-path = let
    vendored = pkgs.writeShellScriptBin "nvf-test-tool" "";
    host = pkgs.writeShellScriptBin "nvf-test-tool" "";
    inherit
      (self.lib.neovimConfiguration {
        inherit pkgs;
        modules = [
          ({config, ...}: {
            vim.vendor.executables = {
              variant = "path";
              tools = [(config.vim.lib.mkVendorTool {package = vendored;})];
            };
          })
        ];
      })
      neovim
      ;
  in
    pkgs.runCommand "nvf-vendor-path" {} ''
      export HOME="$TMPDIR"
      resolve() {
        ${neovim}/bin/nvim --headless -i NONE -c 'lua io.stdout:write(vim.fn.exepath("nvf-test-tool"))' -c 'qa!'
      }
      [ "$(resolve)" = "${vendored}/bin/nvf-test-tool" ]
      [ "$(PATH="${host}/bin:$PATH" resolve)" = "${host}/bin/nvf-test-tool" ]
      touch "$out"
    '';

  nvf-nix = pkgs.testers.runNixOSTest {
    name = "nvf-nix";
    nodes.machine = {
      virtualisation.graphics = false;
      virtualisation.memorySize = 512;
      environment.systemPackages = [self.packages.${system}.nix];
    };

    testScript = ''
      machine.wait_for_unit("multi-user.target")
      machine.succeed("nvim --headless +q")
      machine.succeed("nvim --headless -c 'lua print(1)' +q")
    '';
  };

  nvf-maximal = pkgs.testers.nixosTest {
    name = "nvf-maximal";
    nodes.machine = {
      virtualisation.graphics = false;
      virtualisation.memorySize = 512;
      environment.systemPackages = [self.packages.${system}.maximal];
    };

    testScript = ''
      machine.wait_for_unit("multi-user.target")
      machine.succeed("nvim --headless +q")
      machine.succeed("nvim --headless -c 'lua print(1)' +q")
    '';
  };
}
