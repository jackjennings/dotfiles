# Replaces the hellboxpy/hell tap. Upstream publishes per-platform binaries on
# GitHub releases, not a buildable source tree.
{ lib, stdenvNoCC, fetchurl }:

let
  version = "0.6.1";
in
stdenvNoCC.mkDerivation {
  pname = "hell";
  inherit version;

  src = fetchurl {
    url = "https://github.com/hellboxpy/hell/releases/download/v${version}/hell-aarch64-apple-darwin";
    sha256 = "44c993225e62607a6cf3233926d259392542e8858a0cfc2637eda3cd8f02df7f";
  };

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 $src $out/bin/hell
    runHook postInstall
  '';

  dontStrip = true;

  meta = {
    description = "Wrapper around uv for running the Hellbox toolchain";
    homepage = "https://github.com/hellboxpy/hell";
    license = lib.licenses.mit;
    mainProgram = "hell";
    platforms = [ "aarch64-darwin" ];
  };
}
