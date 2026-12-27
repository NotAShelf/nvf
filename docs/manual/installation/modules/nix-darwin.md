## nix-darwin Module {#ch-darwin-module}

[nix-darwin]: https://github.com/nix-darwin/nix-darwin

The [nix-darwin] module allows us to customize the different `vim` options from
inside the nix-darwin configuration without having to call for the wrapper
yourself. It provides the same `programs.nvf` options as the NixOS module.

### With Flakes {#sec-darwin-flakes}

Make sure that your system meets the
[flake prerequisites](#sec-flakes-prerequisites), then add **nvf** to the inputs
of your `flake.nix` and import `darwinModules.default` in your configuration.

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf.url = "github:notashelf/nvf";
  };

  outputs = { nix-darwin, nvf, ... }: {
    # ↓ this is your host output in the flake schema
    darwinConfigurations."your-hostname" = nix-darwin.lib.darwinSystem {
      modules = [
        nvf.darwinModules.default # <- this imports the nix-darwin module that provides the options
        ./configuration.nix # <- your host entrypoint, `programs.nvf.*` may be defined here
      ];
    };
  };
}
```

### Usage {#sec-darwin-usage}

Once the module is properly imported by your host, you will be able to use the
`programs.nvf` module option anywhere in your configuration in order to
configure **nvf**.

```nix
# configuration.nix
{
  programs.nvf = {
    enable = true;

    # Set `EDITOR` to `nvim`
    defaultEditor = true;

    # Your settings need to go into the settings attribute set
    # most settings are documented in the appendix
    settings = {
      vim.viAlias = false;
      vim.vimAlias = true;
      vim.lsp = {
        enable = true;
      };
    };
  };
}
```

::: {.note}

**nvf** exposes a lot of options, most of which are not referenced in the
installation sections of the manual. You may find all available options in the
[appendix](https://notashelf.github.io/nvf/options.html)

:::

### Without Flakes {#sec-darwin-flakeless}

Fetch the repository as described for [NixOS](#sec-nixos-flakeless), and import
`nvf.darwinModules.nvf` instead of `nvf.nixosModules.nvf`.
