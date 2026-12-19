{
  lib,
  fetchFromGitHub,
  buildGoModule,
  stdenv,

  pkg-config,
  ocl-icd,
  opencl-headers,

  matrix-rig,
}:
buildGoModule (finalAttrs: {
  pname = "matrix-rig-cl";
  version = "0-unstable-2026-11-28";

  src = fetchFromGitHub {
    owner = "tulir";
    repo = "matrix-rig";
    rev = "7357550542b6aa640de524adb80be35fca1ae592";
    hash = "sha256-lMx6SnQa5vgwZpcsZyzdA8UnSDMZIJTcfTbeNBYNjhw=";
  };

  vendorHash = "sha256-PFvmZ2zQ/iIxQYbShmYl4MkLDUfO4Q+OgnwEzxsvtXw=";

  nativeBuildInputs = [ pkg-config ];

  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
    ocl-icd
    opencl-headers
  ];

  env.CGO_ENABLED = "1";

  inherit (matrix-rig) meta;
})
