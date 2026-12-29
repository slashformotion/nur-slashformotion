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
  sqlite,
  nix-update-script,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "cosmic-ext-applet-clipboard-manager";
  version = "0.1.0-unstable-2026-12-23";

  src = fetchFromGitHub {
    owner = "cosmic-ext-orbit";
    repo = "clipboard-manager";
    rev = "0713b86bc1e6b821a32225b3701c79908b6019b3"; # master
    hash = "sha256-AMOQIRbL2Qpr0/CeudmvrmwfuZsqYUEjYVbSwA9Cqro=";
  };

  cargoHash = "sha256-ABo4fAtFCaIyNukOUZqHpBhR0fANkb/h7lz755LyRpA=";

  nativeBuildInputs = [
    pkg-config
    makeBinaryWrapper
  ];

  buildInputs = [
    fontconfig
    freetype
    libxkbcommon
    wayland
    sqlite
  ];

  postInstall = ''
    install -Dm644 res/desktop_entry.desktop -t $out/share/applications
    install -Dm644 res/app_icon.svg $out/share/icons/hicolor/scalable/apps/io.github.cosmic_utils.cosmic-ext-applet-clipboard-manager-symbolic.svg
    install -Dm644 res/config_schema.json $out/share/configurator/io.github.cosmic_utils.cosmic-ext-applet-clipboard-manager.json
  '';

  postFixup = ''
    wrapProgram $out/bin/cosmic-ext-applet-clipboard-manager \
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
    description = "Clipboard manager applet for COSMIC";
    homepage = "https://github.com/cosmic-ext-orbit/clipboard-manager";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
    mainProgram = "cosmic-ext-applet-clipboard-manager";
  };
})
