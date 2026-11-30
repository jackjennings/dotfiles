# Packages that nixpkgs does not carry. Each one replaces a Homebrew formula
# that came from a third-party tap, so there is no upstream to track and the
# version and hash in each file have to be bumped by hand.
final: prev: {
  acli = final.callPackage ./pkgs/acli.nix { };
  agent-browser = final.callPackage ./pkgs/agent-browser.nix { };
  hell = final.callPackage ./pkgs/hell.nix { };
  invoice = final.callPackage ./pkgs/invoice.nix { };
  pi-coding-agent = final.callPackage ./pkgs/pi-coding-agent { };
  pup = final.callPackage ./pkgs/pup.nix { };
  z = final.callPackage ./pkgs/z.nix { };
}
