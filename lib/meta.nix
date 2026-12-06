{lib, ...}: let
  inherit (lib.strings) escapeNixIdentifier getName;

  getVendorExe' = config: pkgs: pkg: binary: let
    cfg = config.vim.vendor.executables;
  in
    if !cfg.enable
    then binary
    else if config.vim.vendor.executables.variant == "exact"
    then lib.meta.getExe' pkg binary
    else
      getVendorExe (pkgs.symlinkJoin {
        name = binary;
        paths = [pkg];
        meta.mainProgram = binary;
        buildInputs = [pkgs.makeBinaryWrapper];
        postBuild = "wrapProgram $out/bin/${binary} --suffix PATH : ${pkg}/bin";
      });

  # inspired by <https://github.com/NixOS/nixpkgs/blob/0d19a549a4d96cf095f8d1f1fcecf2863710ad03/lib/meta.nix#L525:C3>
  getVendorExe = config: pkgs: pkg:
    getVendorExe' config pkgs pkg (pkg.meta.mainProgram or (
      throw
      "getExe: Package ${
        escapeNixIdentifier pkg.meta.name or pkg.pname or pkg.name
      } does not have the meta.mainProgram attribute."
      getName
      pkg
    ));
in {
  inherit getVendorExe' getVendorExe;
}
