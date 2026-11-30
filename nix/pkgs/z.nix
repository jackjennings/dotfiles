# nixpkgs has zsh-z and zoxide, but not rupa/z, and the two are not
# drop-in equivalents: they keep their own datafile formats, so switching
# would discard the existing ~/.z history.
{ lib, stdenvNoCC, fetchurl }:

let
  version = "1.12";
in
stdenvNoCC.mkDerivation {
  pname = "z";
  inherit version;

  src = fetchurl {
    url = "https://github.com/rupa/z/archive/refs/tags/v${version}.tar.gz";
    sha256 = "7d8695f2f5af6805f0db231e6ed571899b8b375936a8bfca81a522b7082b574e";
  };

  # The default make target regenerates the README with groff. There is nothing
  # to compile — z is one shell script.
  dontBuild = true;

  # Homebrew installs this at etc/profile.d/z.sh. Under nix the per-package
  # path changes with every rebuild, so it goes in share/z and
  # modules/packages.nix links it into /run/current-system/sw for .zshrc.
  installPhase = ''
    runHook preInstall
    install -Dm644 z.sh $out/share/z/z.sh
    install -Dm644 z.1 $out/share/man/man1/z.1
    runHook postInstall
  '';

  meta = {
    description = "Tracks most-used directories to make cd smarter";
    homepage = "https://github.com/rupa/z";
    license = lib.licenses.wtfpl;
    platforms = lib.platforms.unix;
  };
}
