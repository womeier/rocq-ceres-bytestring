{
  lib,
  mkRocqDerivation,
  equations,
  metarocq-utils,
  stdlib,
  version ? null,
}:

mkRocqDerivation {

  pname = "ceres-bs";
  repo = "rocq-ceres-bytestring";
  opam-name = "rocq-ceres-bytestring";
  owner = "peregrine-project";

  inherit version;
  defaultVersion = null;

  useDune = true;

  propagatedBuildInputs = [ stdlib equations metarocq-utils ];
  doCheck = true;
  checkPhase = ''
    runHook preCheck
    dune build --profile release -j "$NIX_BUILD_CORES" test tutorial
    runHook postCheck
  '';

  meta = {
    description = "Library for serialization to S-expressions using bytestrings";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ _4ever2 ];
  };
}
