# Replaces the datadog-labs/pack tap. The pup source is not public; only the
# GoReleaser artifacts are.
{ lib, stdenvNoCC, fetchurl, installShellFiles }:

let
  version = "2.4.3";
in
stdenvNoCC.mkDerivation {
  pname = "pup";
  inherit version;

  src = fetchurl {
    url = "https://github.com/DataDog/pup/releases/download/v${version}/pup_${version}_Darwin_arm64.tar.gz";
    sha256 = "16c4572c0c0d5fb3b18f640fbf57f16252e5ecf13d44f77f906c6ed4ac3bb267";
  };

  sourceRoot = ".";

  nativeBuildInputs = [ installShellFiles ];

  installPhase = ''
    runHook preInstall
    install -Dm755 pup $out/bin/pup
    runHook postInstall
  '';

  # Completions come from the binary's own command tree, so they stay in step
  # with the installed version instead of being vendored.
  postInstall = ''
    installShellCompletion --cmd pup \
      --bash <($out/bin/pup completions bash) \
      --zsh <($out/bin/pup completions zsh) \
      --fish <($out/bin/pup completions fish)
  '';

  dontStrip = true;

  meta = {
    description = "Command-line wrapper for the Datadog APIs";
    homepage = "https://github.com/datadog-labs/pup";
    license = lib.licenses.asl20;
    mainProgram = "pup";
    platforms = [ "aarch64-darwin" ];
  };
}
