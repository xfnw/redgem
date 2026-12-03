{ crane
, lib
, pkgconf
, aws-lc
, runCommand
, zip
, stdenv
, profile ? "smol"
}:

let
  self = crane.buildPackage {
    src = lib.fileset.toSource {
      root = ./.;
      fileset = lib.fileset.unions [
        ./Cargo.lock
        ./Cargo.toml
        ./src
      ];
    };

    nativeBuildInputs = [ pkgconf ];
    buildInputs = [ aws-lc ];

    env = {
      CARGO_PROFILE = profile;
      REDGEM_VERSION_INFO = "nix (${placeholder "out"})";
      AWS_LC_SYS_USE_SYSTEM = true;
    };

    passthru.withZip = file: runCommand "redgem.zip" {
      nativeBuildInputs = [ zip ];
    } ''
      cp --no-preserve=all ${file} files.zip
      zip -J files.zip
      cat ${lib.getExe self} files.zip > $out
      zip -A $out
      chmod +x $out
    '';

    meta.mainProgram = "redgem${stdenv.targetPlatform.extensions.executable}";
  };
in self
