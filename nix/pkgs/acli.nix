# Replaces the atlassian/acli tap. Atlassian ships only prebuilt binaries, so
# this unpacks their release tarball rather than building from source.
{ lib, stdenvNoCC, fetchurl }:

let
  version = "1.3.40-stable";
in
stdenvNoCC.mkDerivation {
  pname = "acli";
  inherit version;

  src = fetchurl {
    url = "https://acli.atlassian.com/darwin/${version}/acli_${version}_darwin_arm64.tar.gz";
    sha256 = "70566186d2e1d01160ef0dc35aefc1ffb46d1dd4a60ff41a45248adf8b897b97";
  };

  # The tarball wraps the binary in acli_<version>_darwin_arm64/, which the
  # default unpack hook strips.
  installPhase = ''
    runHook preInstall
    install -Dm755 acli $out/bin/acli
    runHook postInstall
  '';

  # Stripping an arm64 Mach-O binary invalidates its code signature and macOS
  # then refuses to exec it.
  dontStrip = true;

  meta = {
    description = "Interact with Atlassian Cloud from the terminal";
    homepage = "https://developer.atlassian.com/cloud/acli/reference/commands/";
    license = lib.licenses.unfree;
    mainProgram = "acli";
    platforms = [ "aarch64-darwin" ];
  };
}
