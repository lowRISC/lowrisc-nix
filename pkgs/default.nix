# Copyright lowRISC Contributors.
# Licensed under the MIT License, see LICENSE for details.
# SPDX-License-Identifier: MIT
{
  pkgs,
  inputs,
  ...
}: rec {
  ncurses5-fhs = pkgs.callPackage ./ncurses5-fhs.nix {};
  ncurses6-fhs = pkgs.callPackage ./ncurses6-fhs.nix {};
  fpga-udev-rules = pkgs.callPackage ./fpga-udev-rules {};

  # OpenTitan packages
  verilator_ot = import ./verilator_ot {inherit pkgs;};
  python_ot = pkgs.callPackage ./python_ot {inherit inputs;};
  # Pinned to OpenTitan's current .bazelversion. `bazel_ot` is a
  # backwards-compatible alias tracking whichever pinned Bazel is current.
  bazel_8_7_0 = pkgs.callPackage ./bazel_8_7_0.nix {};
  bazel_ot = bazel_8_7_0;
  verible_ot = pkgs.callPackage ./verible_ot.nix {};
  verible_0_0_4080 = pkgs.callPackage ./verible_0_0_4080.nix {};
  # libclang for the rules_rust bindgen toolchain (see pkgs/libclang.nix).
  libclang_21 = pkgs.callPackage ./libclang.nix {llvmPackages = pkgs.llvmPackages_21;};
  sv-lang_11 = import ./sv-lang11.nix {inherit pkgs;};

  # CherIoT packages
  spike-ibex-cosim = pkgs.callPackage ./spike.nix {};
  llvm_cheriot = pkgs.callPackage ./llvm_cheriot.nix {};
  cheriot-sim = pkgs.callPackage ./cheriot-sim.nix {};
  cheriot-audit = pkgs.callPackage ./cheriot-audit.nix {};

  verilator_caliptra = pkgs.callPackage ./verilator_caliptra.nix {inherit inputs;};

  # General EDA packages
  verilator_5_040 = pkgs.callPackage ./verilator_5_040.nix {};
  verilator_5_048 = pkgs.callPackage ./verilator_5_048.nix {};
  verilator_5_050 = pkgs.callPackage ./verilator_5_050.nix {};
  verilator_5_054 = pkgs.callPackage ./verilator_5_054.nix {};
  # UVM library for compiling UVM testbenches with Verilator, as UVM_HOME.
  uvm_verilator = pkgs.callPackage ./uvm_verilator.nix {};

  # CHERI
  llvm_cheri = pkgs.callPackage ./llvm_cheri.nix {};
  # Version 0.9.10 of the specification
  llvm_cheri_rvy_0910 = llvm_cheri.overrideAttrs (_: {
    version = "20.0.0-rvy-0910-457ae0c4c4a9";
    src = pkgs.fetchFromGitHub {
      owner = "Capabilities-Limited";
      repo = "cheri-alliance-llvm-project";
      rev = "457ae0c4c4a969882b0c26004920d8bfe51cc395";
      hash = "sha256-+0Ec4rut3F2JvNtq/HGEXefbIvKCDHHSyP1nPo4Z6mY=";
    };
  });

  # IT packages
  gcsfuse = pkgs.callPackage ./gcsfuse {};
  gcs-fuse-csi-driver-sidecar-mounter = pkgs.callPackage ./gcs-fuse-csi-driver-sidecar-mounter.nix {inherit gcsfuse;};
  container-hotplug = pkgs.callPackage ./container-hotplug {};
  parallel-cp = pkgs.callPackage ./parallel-cp.nix {};

  uf2conv = pkgs.callPackage ./uf2conv.nix {};
  sv-lang_7 = import ./sv-lang7.nix {inherit pkgs;};
  sv-bugpoint = pkgs.callPackage ./sv-bugpoint.nix {sv-lang = sv-lang_7;};
  veridian = pkgs.callPackage ./veridian/default.nix {inherit sv-lang_7;};
  peakrdl = pkgs.callPackage ./peakrdl.nix {};

  riscv64-gcc = pkgs.pkgsCross.riscv64.buildPackages.gcc;
  riscv64-gcc_caliptra = pkgs.callPackage ./riscv64-gcc_caliptra {};
  lowrisc-toolchain-gcc-rv32imcb = pkgs.callPackage ./lowrisc-toolchain-gcc-rv32imcb.nix {};
  lowrisc-toolchain-gcc-rv64imac = pkgs.callPackage ./lowrisc-toolchain-gcc-rv64imac.nix {};
}
