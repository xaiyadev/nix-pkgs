{
  mkShell,
  patchelf,
  nix-index,
}:
mkShell {
  packages = [
    patchelf
    nix-index
  ];
}
