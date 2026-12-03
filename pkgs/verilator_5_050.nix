# Copyright lowRISC Contributors.
# Licensed under the MIT License, see LICENSE for details.
# SPDX-License-Identifier: MIT
{
  fetchFromGitHub,
  verilator,
}:
verilator.overrideAttrs (old: {
  version = "5.050";
  src = fetchFromGitHub {
    owner = "verilator";
    repo = "verilator";
    rev = "v5.050";
    sha256 = "sha256-ZOwBBbVNP0PaYUvrjdvbWu88fZOZ6IJ8BHAiajcOjP8=";
  };
  # nixpkgs' postPatch rewrites "/bin/echo" in bin/verilator, but upstream
  # Verilatorswitched that check to /bin/sh, so the substitution no longer
  # matches. Downgrade it to a warning.
  postPatch = builtins.replaceStrings ["--replace-fail"] ["--replace-warn"] old.postPatch;
})
