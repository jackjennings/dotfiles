# nix-darwin packages

CLIs are installed from this flake instead of a Brewfile. Homebrew is still
installed and still manages casks — see `home/Brewfile.tmpl` for why.

The flake lives here rather than under `home/` because `flake.lock` has to be
committed. chezmoi copies source → `~` in one direction only, so a lockfile
updated in `~` could never flow back.

## Layout

| Path | Contents |
| --- | --- |
| `flake.nix` | Inputs and the single `darwinConfigurations` entry |
| `modules/packages.nix` | `environment.systemPackages` — the former `brew` lines |
| `modules/system.nix` | Shell registration, platform, state version |
| `overlay.nix` | Wires in everything under `pkgs/` |
| `pkgs/` | Hand-written derivations for packages nixpkgs does not carry |

No home-manager. chezmoi owns dotfiles, and home-manager writes its files into
the nix store, which is world-readable — the GPG and 1Password templates in
`home/` cannot go there.

## Applying

`chezmoi apply` runs `home/run_onchange_001_nix-darwin.sh.tmpl`, which switches
whenever any file in this directory changes. By hand:

```sh
sudo darwin-rebuild switch --flake .#"$(scutil --get LocalHostName)"
```

Build without activating, which is what CI or a review would do:

```sh
nix build .#darwinConfigurations."$(scutil --get LocalHostName)".system
```

Build one hand-written package:

```sh
nix build .#pup && ./result/bin/pup --help
```

## Upgrading

nixpkgs packages move with the lockfile:

```sh
nix flake update
```

Everything in `pkgs/` is pinned by hand and does not. Each file carries a
version and a hash that have to be bumped together; the build fails with the
correct hash when the version changes, and that value gets pasted in.

`pi-coding-agent` needs more than a version bump. Its published tarball has no
usable lockfile, so `package-lock.json` next to its derivation is generated out
of band and committed — see the comment in
`pkgs/pi-coding-agent/default.nix`.

This is the ongoing cost of the migration. Seven packages have no nixpkgs
derivation to track, so the upgrade that `brew upgrade` did for free is now
manual:

| Package | Why |
| --- | --- |
| `acli` | atlassian/acli tap; Atlassian ships signed binaries only |
| `hell` | hellboxpy/hell tap; GitHub release binaries |
| `pup` | datadog-labs/pack tap; source is not public |
| `invoice` | In homebrew/core, not in nixpkgs |
| `pi-coding-agent` | In homebrew/core, not in nixpkgs |
| `agent-browser` | In homebrew/core, not in nixpkgs |
| `z` | nixpkgs has zsh-z and zoxide, neither of which reads `~/.z` |
