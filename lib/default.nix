{ lib }:

let
  callLibs = file: import file { inherit lib; };
in
{
  trivial = callLibs ./trivial.nix;
  sources = callLibs ./sources.nix;
  readTree = callLibs ./readTree.nix;
  strings = callLibs ./strings.nix;
}
