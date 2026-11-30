{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Shells and core utilities
    bash
    zsh
    # Homebrew's coreutils installs GNU tools under a `g` prefix (gls, gcp).
    # Plain `coreutils` in nixpkgs installs them unprefixed, which shadows the
    # BSD tools in /usr/bin and changes the behaviour of scripts that expect
    # them. `-prefixed` keeps the Homebrew naming.
    coreutils-prefixed
    curl
    tree
    z

    # Development
    chezmoi
    cloc
    croc
    deno
    devcontainer
    git
    git-absorb
    jq
    shellcheck
    sqlite
    yq-go # Homebrew's `yq` is mikefarah/yq; nixpkgs `yq` is the Python jq wrapper
    bun
    unison-ucm # Homebrew: unisonlang

    # Editors
    helix
    neovim
    vim

    # Fonts and typography
    fontconfig
    fonttools
    ttfautohint
    woff2

    # Infrastructure
    kubectl # Homebrew: kubernetes-cli
    kubectx
    ollama
    qemu

    # Security
    gnupg
    openssl

    # Databases
    harlequin

    # Graphics
    imagemagick

    # Search
    fzf

    # From ../overlay.nix — no nixpkgs equivalent
    acli
    agent-browser
    hell
    invoice
    pi-coding-agent
    pup
  ];

  # `z` ships a shell script rather than a binary. Linking share/z gives
  # .zshrc a path that survives generation changes:
  # /run/current-system/sw/share/z/z.sh
  environment.pathsToLink = [ "/share/z" ];
}
