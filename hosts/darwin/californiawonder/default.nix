{ pkgs, ... }: {
  imports = [ ./homebrew.nix ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.trusted-users = [ "officeglen" ];

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [ git ];

  system.defaults = {
    dock.autohide = true;
    finder.AppleShowAllExtensions = true;
    finder.FXPreferredViewStyle = "clmv";
    NSGlobalDomain.AppleInterfaceStyle = "Dark";
    NSGlobalDomain.KeyRepeat = 2;
    NSGlobalDomain.InitialKeyRepeat = 15;
  };

  security.pam.services.sudo_local.touchIdAuth = true;

  # Set to your macOS version (sw_vers -productVersion | cut -d. -f1)
  system.stateVersion = 5;
}
