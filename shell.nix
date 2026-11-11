{
  mkShell,
  callPackage,
}:
let
  defaultPackage = callPackage ./pkgs/ctrlem.nix { };
in
mkShell {
  inputsFrom = [ defaultPackage ];

  packages = [ ];
}
