{ lib, buildGoModule, fetchurl }:

buildGoModule rec {
  pname = "invoice";
  version = "0.1.0";

  src = fetchurl {
    url = "https://github.com/maaslalani/invoice/archive/refs/tags/v${version}.tar.gz";
    sha256 = "f34f20f6491f42c0e94dbde433a578f0dba98938f2e3186018d3e16d050abdaf";
  };

  # Bumped by hand on every version change: the build fails with the correct
  # value, which gets pasted in here.
  vendorHash = "sha256-8VhBflnpsJ5h8S6meDFZKCcS2nz5u4kPE9W710gJG4U=";

  meta = {
    description = "Command-line invoice generator";
    homepage = "https://github.com/maaslalani/invoice";
    license = lib.licenses.mit;
    mainProgram = "invoice";
  };
}
