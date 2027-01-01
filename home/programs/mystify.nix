{ pkgs, inputs, ... }:

let
  libs = with pkgs; [
    alsa-lib
    libpulseaudio
    openssl
    dbus
    wayland
    libxkbcommon
    vulkan-loader
    libGL
    libx11
    libxcb
    libxcursor
    libxi
    libxrandr
  ];

  mystify = pkgs.rustPlatform.buildRustPackage {
    pname = "mystify";
    version = "git";
    src = inputs.mystify;

    cargoLock = {
      lockFile = "${inputs.mystify}/Cargo.lock";
      allowBuiltinFetchGit = true;
    };

    cargoBuildFlags = [ "-p" "mystify" ];
    doCheck = false;

    nativeBuildInputs = with pkgs; [ pkg-config makeWrapper ];
    buildInputs = libs;

    postInstall = ''
      wrapProgram $out/bin/Mystify \
        --prefix LD_LIBRARY_PATH : ${pkgs.lib.makeLibraryPath libs}
    '';
  };
in
  {
    home.packages = [ mystify ];

    xdg.desktopEntries.mystify = {
      name = "Mystify";
      genericName = "Music Player";
      comment = "Listen to Spotify";
      icon = "${inputs.mystify}/assets/logo-256.png";
      exec = "${mystify}/bin/Mystify";
      categories = [ "Audio" "Music" "Player" ];
      settings = {
        Keywords = "spotify;music;player";
        StartupWMClass = "mystify";
      };
    };
  }
