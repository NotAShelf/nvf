{lib, ...}: let
  inherit (lib.nvim.languages) mkEnable;
in {
  imports = [
    ./angular.nix
    ./arduino.nix
    ./asciidoc.nix
    ./asm.nix
    ./astro.nix
    ./awk.nix
    ./bash.nix
    ./beancount.nix
    ./clang.nix
    ./clojure.nix
    ./cmake.nix
    ./csharp.nix
    ./css.nix
    ./cue.nix
    ./dart.nix
    ./docker.nix
    ./elixir.nix
    ./elm.nix
    ./env.nix
    ./fish.nix
    ./fluent.nix
    ./fsharp.nix
    ./gdscript.nix
    ./gettext.nix
    ./gleam.nix
    ./glsl.nix
    ./go.nix
    ./graphql.nix
    ./haskell.nix
    ./hcl.nix
    ./helm.nix
    ./html.nix
    ./http.nix
    ./java.nix
    ./jinja.nix
    ./jq.nix
    ./json.nix
    ./json5.nix
    ./julia.nix
    ./just.nix
    ./kotlin.nix
    ./liquid.nix
    ./lisp.nix
    ./lua.nix
    ./make.nix
    ./markdown.nix
    ./nim.nix
    ./nix.nix
    ./nu.nix
    ./ocaml.nix
    ./odin.nix
    ./openscad.nix
    ./php.nix
    ./powershell.nix
    ./protobuf.nix
    ./pug.nix
    ./python.nix
    ./qml.nix
    ./query.nix
    ./r.nix
    ./ruby.nix
    ./rust.nix
    ./scala.nix
    ./scss.nix
    ./scss.nix
    ./sql.nix
    ./standard-ml.nix
    ./svelte.nix
    ./tera.nix
    ./terraform.nix
    ./tex.nix
    ./toml.nix
    ./tsx.nix
    ./twig.nix
    ./typescript.nix
    ./typst.nix
    ./vala.nix
    ./vhdl.nix
    ./vue.nix
    ./wgsl.nix
    ./xml.nix
    ./yaml.nix
    ./zig.nix
    ./zsh.nix
  ];

  options.vim.languages = {
    # Those are still managed by plugins, and should be enabled here.
    enableDAP = mkEnable "Debug Adapter";
    enableTreesitter = mkEnable "Treesitter";
    enableFormat = mkEnable "Formatting";
    enableExtraDiagnostics = mkEnable "extra diagnostics";
  };
}
