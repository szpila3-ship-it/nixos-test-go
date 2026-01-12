{ config, pkgs, ... }:

{
  #### GC / SYSTEM ####
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  #### LOCALE ####
  time.timeZone = "Europe/Warsaw";
  i18n.defaultLocale = "pl_PL.UTF-8";
  console.keyMap = "pl";

  #### AUDIO ####
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
  security.rtkit.enable = true;

  #### USER ####
  users.users.draxmen = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  #### NARZĘDZIA ####
  environment.systemPackages = with pkgs; [
    git
    vim
    curl
    wget
    tree
    zip
    unzip
    unrar
    rar
    firefox
  ];
  
  # Obsługa grafiki (również 32-bit dla Steam/Wine)
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  
  # Wymagane dla PIN w GNOME / GDM
  services.accounts-daemon.enable = true;

  # PAM + GNOME Keyring (również dla autologinu)
  security.pam.services.gdm.enableGnomeKeyring = true;
  security.pam.services.gdm-autologin.enableGnomeKeyring = true;
  security.pam.services.login.enableGnomeKeyring = true;

  nixpkgs.config.allowUnfree = true;
}
