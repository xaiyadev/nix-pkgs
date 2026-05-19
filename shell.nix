{
  mkShell,
  callPackage,
}:
let
  defaultPackage = callPackage ./pkgs/discord-music-presence.nix { };
in
mkShell {
  inputsFrom = [ defaultPackage ];

  packages = [ ];
}
