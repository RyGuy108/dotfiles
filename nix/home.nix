{ pkgs, username, homeDirectory, ... }:
{
  home.username = username;
  home.homeDirectory = homeDirectory;
  home.stateVersion = "25.11";
  home.packages = import ./packages.nix { inherit pkgs; };

  # Existing ~/.zshrc, ~/.config/nvim, etc. are already linked to this repo.
  # Keep Home Manager from taking ownership of those live paths.
  programs.home-manager.enable = true;
}
