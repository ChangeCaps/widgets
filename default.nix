{ pkgs ? import <nixpkgs> {} }:

pkgs.rustPlatform.buildRustPackage rec {
  pname = "widgets";
  version = "0.1.0";
  src = pkgs.lib.cleanSource ./.;

  cargoLock = {
    lockFile = ./Cargo.lock;
    outputHashes = {
      "ori-0.1.0" = "sha256-ezjG5SsFUA7MY6S3Una/NZPadVCsvX9hOIlF3XPmqdo=";
      "ori-native-0.1.0" = "sha256-+VlQcG9CNtQRxaEj8X4KWruZglOWOCsvdeTZXFqB/QQ=";
      "bespoke-0.1.0" = "sha256-XT7fZdagePMOZDhbs+TYsouISl962T/i0kgAABzgLio=";
    };
  };

  nativeBuildInputs = [
    pkgs.pkg-config
    pkgs.rust-analyzer
    pkgs.gtk4
    pkgs.gtk4-layer-shell
    pkgs.librsvg
    pkgs.pulseaudio
    pkgs.dbus
    pkgs.aws-lc
  ];

  buildInputs = [
    pkgs.gtk4
    pkgs.gtk4-layer-shell
    pkgs.librsvg
    pkgs.pulseaudio
    pkgs.dbus
    pkgs.aws-lc
  ];

  LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath buildInputs;
}
