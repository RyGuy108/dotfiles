{ config, lib, pkgs, username, homeDirectory, ... }:
let
  dotfiles = "${homeDirectory}/Documents/dotfiles";
  link = path: {
    source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}";
  };
in {
  home.username = username;
  home.homeDirectory = homeDirectory;
  home.stateVersion = "25.11";
  home.packages = import ./packages.nix { inherit pkgs; };

  # Keep the current live-edit behavior while Home Manager owns the links.
  # A fresh Mac must clone this repository to ~/Documents/dotfiles first.
  home.file = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    ".zshrc" = link "zshrc";
    ".vimrc" = link "vimrc";
    ".tmux.conf" = link "tmux.conf";
    ".wezterm.lua" = link "wezterm.lua";
    ".config/starship.toml" = link "starship.toml";
    ".config/nvim" = link "nvim";
  };

  programs.home-manager.enable = true;
}
