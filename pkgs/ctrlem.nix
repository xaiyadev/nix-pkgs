{
  lib,
  fetchurl,
  stdenv,

  zlib,
  icu,

  openssl,
  freetype,
  fontconfig,

  libGL,
  libX11,
  libICE,
  libSM,
  libxkbcommon,

  autoPatchelfHook,
  makeWrapper
}:
let
  runtimeInputs = [
    stdenv.cc.cc.lib

    fontconfig
    freetype
    zlib
    icu
    openssl
    libGL
    libxkbcommon

    libX11
    libICE
    libSM
  ];
in
stdenv.mkDerivation rec {
  pname = "ctrlem";
  version = "1.0.0";



  # Binary is downloaded with .zip extension for compatibility with the legacy update distribution system
  dontUnpack = true;   
  dontStrip = true;


  src = fetchurl {
    url = "https://ctrlem.annie.sh/downloads/legacy/ctrlemclient_linux.zip";
    hash = "sha256-4VDbKVbZMWCzRzCrwhywwxbPiSxDj2qQshvBd7QOmes=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    makeWrapper
  ];

  buildInputs = runtimeInputs;


  installPhase = ''
    mkdir -p $out/bin

    install -Dm755 ${src} $out/bin/${pname}-unwrapped
    chmod +x $out/bin/${pname}-unwrapped

    makeWrapper $out/bin/${pname}-unwrapped $out/bin/${pname} \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeInputs}"

    chmod +x $out/bin/${pname}
  '';

  meta = {
    description = "";
    homepage = "https://ctrlem.com/";
    license = lib.licenses.unfreeRedistributable;
    mainProgram = pname;
  };
}
