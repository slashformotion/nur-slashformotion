{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  makeBinaryWrapper,
  fontconfig,
  freetype,
  libxkbcommon,
  wayland,
  libx11,
  libxcb,
  nix-update-script,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "gui-scale-applet";
  version = "3.10.20-unstable-2026-12-23";

  src = fetchFromGitHub {
    owner = "cosmic-ext-orbit";
    repo = "gui-scale-applet";
    rev = "4fbaa94b4afb9f1b4d496e678e10dd5b0147670a"; # main
    hash = "sha256-6xNxDPnju691l8Fs1kcsIsBGZP/OFldKl25uuuS98NI=";
  };

  cargoHash = "sha256-If8vujmsTq5SFENuD+NyatG4cFCuUaORuDswF93bftY=";

  nativeBuildInputs = [
    pkg-config
    makeBinaryWrapper
  ];

  buildInputs = [
    fontconfig
    freetype
    libxkbcommon
    wayland
  ];

  postInstall = ''
    install -Dm644 data/com.bhh32.gui-scale-applet.desktop -t $out/share/applications
    install -Dm644 data/com.bhh32.gui-scale-applet.metainfo.xml -t $out/share/metainfo
    install -Dm644 data/icons/scalable/apps/com.bhh32.gui-scale-applet.png -t $out/share/icons/hicolor/scalable/apps
  '';

  postFixup = ''
    wrapProgram $out/bin/gui-scale-applet \
      --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [
          wayland
          libxkbcommon
          libx11
          libxcb
          fontconfig
          freetype
        ]
      }
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "COSMIC applet for Tailscale";
    homepage = "https://github.com/cosmic-ext-orbit/gui-scale-applet";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
    mainProgram = "gui-scale-applet";
  };
})
