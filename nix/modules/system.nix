{ pkgs, ... }:

{
  nixpkgs.hostPlatform = "aarch64-darwin";

  # The Determinate installer manages /etc/nix/nix.conf and the daemon, so
  # nix-darwin must not take ownership of either.
  nix.enable = false;

  # Registers the nix-store zsh in /etc/shells. Without this, chsh refuses the
  # path and run_onchange_set-shell.sh has nothing valid to point at.
  environment.shells = [ pkgs.zsh ];

  # Only installs completions and sets up /etc/zshrc hooks. The interactive
  # configuration stays in chezmoi's dot_zshrc.tmpl and dot_oh-my-zsh-custom.
  programs.zsh = {
    enable = true;
    enableCompletion = false;
  };

  # Replaces `brew services start ollama`. brew services only knows about
  # formulae it installed, and ollama now comes from the flake.
  launchd.user.agents.ollama = {
    command = "${pkgs.ollama}/bin/ollama serve";
    serviceConfig = {
      KeepAlive = true;
      RunAtLoad = true;
      StandardOutPath = "/tmp/ollama.log";
      StandardErrorPath = "/tmp/ollama.log";
    };
  };

  system.primaryUser = "jack";
  system.stateVersion = 6;
}
