{ system ? builtins.currentSystem
, pins ? import ./npins
, pkgs ? import pins.nixpkgs { inherit system; }
, crane ? import pins.crane { inherit pkgs; }
}:

{
  redgem = pkgs.callPackage ./package.nix { inherit crane; };

  redgem32Static = let
    pkgsOverlay = pkgs.extend (final: prev: {
      # build build go tries to use wrong CC for cgo
      aws-lc = prev.aws-lc.overrideAttrs { env.CGO_ENABLED = 0; };
    });
    pkgs' = pkgsOverlay.pkgsCross.musl32.pkgsStatic;
  in pkgs'.callPackage ./package.nix {
    crane = import pins.crane { pkgs = pkgs'; };
  };
}
