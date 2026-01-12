{ config, pkgs, lib, ... }:

{
  #### 🖥️ GNOME + GDM ####

  services.displayManager.gdm = {
    enable = true;
    wayland = true;
  };

  services.desktopManager.gnome.enable = true;

  # KRYTYCZNE dla autologinu z Wayland
  services.displayManager.defaultSession = "gnome";

  #### 🧰 Narzędzia GNOME ####
  environment.systemPackages = with pkgs; [
    gnome-tweaks
    papirus-icon-theme
    bibata-cursors
  ];

  programs.dconf.enable = true;
}

