# Generic NixOS system configuration.
#
# To add a new host:
# 1. Add an entry to nixosConfigurations in flake.nix with the desired hostname.
# 2. Place your hardware-configuration.nix next to this file (or per-host directory).
# 3. Update the username in home-manager.users and users.users below.
#
# Apply: nixos-rebuild switch --flake .#<hostname>
{ pkgs, modulesPath, ... }: {
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.trusted-users = [ "@wheel" ];
  nixpkgs.config.allowUnfree = true;

  # EFI bootloader — swap for grub if needed
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.networkmanager.enable = true;

  time.timeZone = "America/Edmonton";
  i18n.defaultLocale = "en_CA.UTF-8";

  # Change "glen" to your desired username
  users.users.glen = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "docker" ];
    shell = pkgs.zsh;
    # Add your public key:
    # openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAA..." ];
  };

  programs.zsh.enable = true;

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  virtualisation.docker.enable = true;

  environment.systemPackages = with pkgs; [
    git
    curl
    wget
    htop
  ];

  system.stateVersion = "24.11";
}
