{
  config,
  lib,
  ...
}: let
  inherit (lib.options) mkEnableOption mkOption literalExpression;
  inherit (lib.types) enum attrsOf anything submodule nullOr str either;
  inherit (lib.nvim.types) mkPluginSetupOption luaInline;
  mkMappingOption = config.vim.lib.mkMappingOption "Atlas";

  mkProviderOption = name: options:
    mkOption {
      type = nullOr (submodule {
        freeformType = attrsOf anything;
        inherit options;
      });
      default = null;
      description = ''
        ${name} provider configuration. Set to `{}` to enable it with Atlas
        defaults. Unlisted Atlas options are passed through as-is.
      '';
    };

  mkSecretOption = description: envVar:
    mkOption {
      type = nullOr (either str luaInline);
      default = null;
      example = literalExpression ''lib.generators.mkLuaInline "vim.env.${envVar}"'';
      description = "${description}.";
    };
in {
  options.vim.git.atlas-nvim = {
    enable = mkEnableOption "review pull requests and manage issues from Neovim [atlas.nvim]";

    setupOpts = mkPluginSetupOption "atlas.nvim" {
      providers = mkOption {
        type = submodule {
          freeformType = attrsOf anything;
          options = {
            github = mkProviderOption "GitHub" {
              hostname = mkOption {
                type = nullOr str;
                default = null;
                example = "github.company.com";
                description = "GitHub Enterprise hostname. Defaults to `GH_HOST`, then `github.com`.";
              };
            };

            gitlab = mkProviderOption "GitLab" {
              base_url = mkOption {
                type = nullOr str;
                default = null;
                example = "https://gitlab.com";
                description = "GitLab instance URL.";
              };
              token = mkSecretOption "GitLab personal access token with `api` scope" "GITLAB_TOKEN";
            };

            bitbucket = mkProviderOption "Bitbucket" {
              user = mkSecretOption "Bitbucket username" "BITBUCKET_USER";
              token = mkSecretOption "Bitbucket API token" "BITBUCKET_TOKEN";
            };

            azure = mkProviderOption "Azure DevOps" {
              base_url = mkOption {
                type = nullOr str;
                default = null;
                example = "https://dev.azure.com/your-organization";
                description = "Azure DevOps organization URL.";
              };
              token = mkSecretOption "Azure DevOps personal access token. Leave unset to authenticate with the Azure CLI (`az login`), which is then installed automatically" "AZURE_DEVOPS_TOKEN";
            };

            jira = mkProviderOption "Jira" {
              base_url = mkOption {
                type = nullOr str;
                default = null;
                example = "https://your-site.atlassian.net";
                description = "Jira site URL.";
              };
              email = mkSecretOption "Jira account email, required for basic authentication" "JIRA_EMAIL";
              token = mkSecretOption "Jira API token" "JIRA_TOKEN";
              auth_method = mkOption {
                type = nullOr (enum ["basic" "bearer"]);
                default = null;
                description = "Jira authentication method. Atlas defaults to `basic`.";
              };
              api_type = mkOption {
                type = nullOr (enum ["cloud" "server"]);
                default = null;
                description = "Jira API type. Atlas defaults to `cloud`.";
              };
            };
          };
        };
        default = {};
        example = literalExpression ''
          {
            github = {};
            azure = {
              base_url = "https://dev.azure.com/your-organization";
              token = lib.generators.mkLuaInline "vim.env.AZURE_DEVOPS_TOKEN";
            };
          }
        '';
        description = ''
          Providers used by Atlas for pull requests and issues. Only configured
          providers are passed to Atlas, and their CLI tools are installed
          automatically. GitHub authenticates through `gh`, so run
          `gh auth login` before using it.

          Avoid writing secrets directly in your configuration, as they end up
          in the world-readable Nix store. Read them at runtime instead, for
          example with `lib.generators.mkLuaInline "vim.env.GITLAB_TOKEN"`.

          See the [Atlas configuration](https://github.com/emrearmagan/atlas.nvim#configuration)
          for all provider options.
        '';
      };

      ui.picker = mkOption {
        type = enum ["default" "snacks" "fzf-lua"];
        default =
          if config.vim.utility.snacks-nvim.enable && (config.vim.utility.snacks-nvim.setupOpts.picker.enabled or false)
          then "snacks"
          else if config.vim.fzf-lua.enable
          then "fzf-lua"
          else "default";
        defaultText = literalExpression ''
          if config.vim.utility.snacks-nvim.enable
            && (config.vim.utility.snacks-nvim.setupOpts.picker.enabled or false)
          then "snacks"
          else if config.vim.fzf-lua.enable
          then "fzf-lua"
          else "default"
        '';
        description = ''
          Picker backend used by Atlas. Defaults to an enabled Snacks picker,
          then fzf-lua, otherwise Atlas's built-in picker. Explicit selection
          avoids optional dependency detection through the lazy-require handler.
        '';
      };
    };

    mappings = {
      open = mkMappingOption "Open actions" "<leader>ga";
      review = mkMappingOption "Review pull request" "<leader>gr";
      browse = mkMappingOption "Browse repository" "<leader>go";
      diff = mkMappingOption "Enter Git range to diff" "<leader>gd";
      notes = mkMappingOption "Local review notes" "<leader>gN";
      search = mkMappingOption "Search providers" "<leader>g/";
    };
  };
}
