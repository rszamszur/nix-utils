{ lib }:

let
  inherit (lib) isPath hasPrefix isDerivation;
in
{
  # Check if the content is path-like (a path, a Nix store path string, or a derivation).
  isPathLike =
    content:
    isPath content
    || (builtins.isString content && hasPrefix "${builtins.storeDir}/" content)
    || isDerivation content;
}
