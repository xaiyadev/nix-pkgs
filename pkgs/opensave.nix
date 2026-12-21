{
  lib,
  fetchurl,
  stdenv,

  autoPatchelfHook,
  wrapGAppsHook3,
  installShellFiles,

  webkitgtk_4_1,
  gtk3,
  gdk-pixbuf,
  libsoup_3,
  glib,
  glib-networking,
}:
stdenv.mkDerivation rec {
  pname = "opensave";
  version = "2.5.0";

  src = fetchurl {
    url = "https://github.com/Liquid-co/OpenSave/releases/download/v${version}/opensave-linux-amd64.tar.gz";
    hash = "sha256-nWBTyavfsJSosQtAPL2em7iISohB8l0C8ag3le2PMOM=";
  };

  nativeBuildInputs = [
    autoPatchelfHook

    wrapGAppsHook3
    installShellFiles
  ];

  buildInputs = [
    webkitgtk_4_1
    gtk3
    gdk-pixbuf
    libsoup_3
    glib
    glib-networking
  ];

  dontWrapGApps = true;

  # install files given from the tar-gz into the folder
  installPhase = ''
    runHook preInstall

    install -Dm755 opensave opensave-cli opensave-relay -t $out/bin
    install -Dm644 opensave.desktop -t $out/share/applications
    install -Dm644 opensave.png -t $out/share/icons/hicolor/512x512/apps

    installManPage man/opensave.1
    installShellCompletion --bash completions/opensave.bash
    installShellCompletion --fish completions/opensave.fish
    installShellCompletion --zsh completions/_opensave

    runHook postInstall
  '';

  # wrap the Program with the now created folder and files
  postFixup = ''
    wrapProgram $out/bin/opensave "''${gappsWrapperArgs[@]}"
  '';

  meta = {
    description = "opensave";
    homepage = "https://github.com/Liquid-co/OpenSave";
    license = lib.licenses.mit;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "opensave-cli";
  };
}
