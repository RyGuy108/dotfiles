{ username, ... }:
{
  # Nix is installed separately; nix-darwin does not replace its daemon setup.
  nix.enable = false;
  nixpkgs.hostPlatform = "aarch64-darwin";
  users.users.${username}.home = "/Users/${username}";
  system.stateVersion = 6;
}
