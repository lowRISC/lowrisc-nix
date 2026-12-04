# Copyright lowRISC Contributors.
# Licensed under the MIT License, see LICENSE for details.
# SPDX-License-Identifier: MIT
#
# The Accellera UVM 1800.2-2017 library with the changes Verilator needs to
# compile it, from CHIPS Alliance. A testbench points Verilator at it with
# UVM_HOME. It is a source tree: there is nothing to build, but it's a package
# so the lowRISC cache keeps a copy for when GitHub can't be reached.
{
  lib,
  fetchFromGitHub,
}:
fetchFromGitHub {
  name = "uvm-verilator-2017-1.0-vlt";
  owner = "chipsalliance";
  repo = "uvm-verilator";
  # The head of the `uvm-2017-1.0-vlt` branch.
  rev = "5a37baacfed0722b523b05decc9b94fe3e9efbe4";
  hash = "sha256-efvVjr2b2D/aCZ3sbipxMGQzCxgbMxZIlHWsxl8aZ78=";
  meta = {
    description = "Accellera UVM 1800.2-2017 library, modified to compile with Verilator";
    homepage = "https://github.com/chipsalliance/uvm-verilator";
    license = lib.licenses.asl20;
    platforms = lib.platforms.all;
  };
}
