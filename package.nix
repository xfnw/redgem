{ crane
, lib
, pkgconf
, aws-lc
, runCommand
, zip
, stdenv
, profile ? "smol"
, withBzip2 ? false
, withDeflate ? true
, withXz ? false
, withZstd ? false
, withTls12 ? true
, withDaemon ? true
, withRecvfd ? false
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

    cargoExtraArgs = lib.concatStringsSep " " (
      [
        "--locked"
        "--no-default-features"
      ]
      ++ (lib.optional withBzip2 "--features bzip2")
      ++ (lib.optional withDeflate "--features deflate")
      ++ (lib.optional withXz "--features xz")
      ++ (lib.optional withZstd "--features zstd")
      ++ (lib.optional withTls12 "--features tls12")
      ++ (lib.optional withDaemon "--features daemon")
      ++ (lib.optional withRecvfd "--features recvfd")
    );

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
