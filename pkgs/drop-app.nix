{
  lib,
  fetchurl,
  stdenv,

  dpkg,
  autoPatchelfHook,
  wrapGAppsHook3,

  webkitgtk_4_1,
  gtk3,
  libsoup_3,
  openssl,
  glib-networking,
  libayatana-appindicator,

  umu-launcher,
}:
stdenv.mkDerivation rec {
  pname = "drop-app";
  version = "0.4.0-rc-6";

  src = fetchurl {
    url = "https://github.com/Drop-OSS/drop/releases/download/v${version}/Drop.Desktop.Client_0.4.0_amd64.deb";
    hash = "sha256-KglBJjoGFihoBF7VFHa0z2zIpnM3NoztwpPfWOziCAc=";
  };

  nativeBuildInputs = [
    autoPatchelfHook

    dpkg
    wrapGAppsHook3
  ];

  buildInputs = [
    webkitgtk_4_1
    gtk3
    libsoup_3
    openssl
    glib-networking
  ];

  runtimeDependencies = [ libayatana-appindicator ];

  # create desktop client from the deb and install
  installPhase = ''
    runHook preInstall

    mkdir -p $out
    cp -r usr/* $out/

    mv "$out/share/applications/Drop Desktop Client.desktop" $out/share/applications/${pname}.desktop

    runHook postInstall
  '';

  # add umu launher as required to use proton
  preFixup = ''
    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ umu-launcher ]})
  '';

  meta = {
    description = "drop-app";
    homepage = "https://github.com/Drop-OSS/drop";
    license = lib.licenses.agpl3Only;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
