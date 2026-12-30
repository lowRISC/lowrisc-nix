# Copyright lowRISC contributors.
#
# SPDX-License-Identifier: MIT
{
  fetchzip,
  stdenv,
  lib,
  ncurses,
  zlib,
}:
stdenv.mkDerivation rec {
  name = "lowrisc-toolchain-rv32imcb";
  version = "20260913-1";
  src = fetchzip {
    url = "https://github.com/lowRISC/lowrisc-toolchains/releases/download/${version}/lowrisc-toolchain-rv32imcb-x86_64-${version}.tar.xz";
    hash = "sha256-5jzJm+t1TFAFznd5YbenoeCLTcK1egUs7PN1mj58YGg=";
  };

  dontConfigure = true;
  dontBuild = true;
  dontPatchELF = true; # We will do this manually in preFixup
  dontStrip = true;

  installPhase = ''
    mkdir -p $out
    cp -R * $out
  '';
  preFixup = ''
    find $out -type f ! -name ".o" | while read f; do
      patchelf "$f" > /dev/null 2>&1                                                      || continue
      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f"      || true
      patchelf --set-rpath ${lib.makeLibraryPath ["$out" stdenv.cc.cc zlib ncurses]} "$f" || true
    done
  '';

  meta = {
    platforms = ["x86_64-linux"];
  };
}
