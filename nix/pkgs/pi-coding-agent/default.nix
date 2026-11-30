{ lib, buildNpmPackage, fetchurl, nodejs }:

buildNpmPackage rec {
  pname = "pi-coding-agent";
  version = "0.85.1";

  # The npm registry tarball, the same source Homebrew uses. The GitHub repo is
  # not the published artifact.
  src = fetchurl {
    url = "https://registry.npmjs.org/@earendil-works/pi-coding-agent/-/pi-coding-agent-${version}.tgz";
    sha256 = "1f498729649bdce647d1160993b4d92bf3c614cc819213bee2f91dd34f2a7af4";
  };

  # The tarball has no top-level package-lock.json, and the example lockfiles
  # under examples/extensions/ carry entries with no integrity field, which
  # prefetch-npm-deps refuses to parse. So the lockfile is generated out of
  # band and committed next to this file:
  #
  #   npm install --package-lock-only --omit=dev --ignore-scripts
  #
  # It has to be regenerated on every version bump.
  # npm-shrinkwrap.json takes precedence over package-lock.json, so the shipped
  # one has to go or the committed lockfile is ignored.
  postPatch = ''
    rm -f npm-shrinkwrap.json
    find examples -name package-lock.json -delete
    cp ${./package-lock.json} package-lock.json
  '';

  npmDepsHash = "sha256-NkdsK4C1bf0P3q/DHGzPNqEQ/MZS1CvaeSOMDZsOXgc=";

  inherit nodejs;

  # dist/bundle/cli.js is prebuilt and committed to the published package.
  dontNpmBuild = true;

  # Homebrew recompiles the clipboard dylib because the npm prebuilt lacks the
  # Mach-O header space its bottle relocation needs. Nix store paths are not
  # relocated, so the prebuilt is used as-is.
  env.PI_SKIP_VERSION_CHECK = "1";

  meta = {
    description = "AI agent toolkit";
    homepage = "https://pi.dev/";
    license = lib.licenses.mit;
    mainProgram = "pi";
  };
}
