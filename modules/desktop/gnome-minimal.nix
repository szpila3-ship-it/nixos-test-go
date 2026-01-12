{ config, pkgs, ... }:

{
  #### ODCHUDZANIE GNOME ####

  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
    gnome-maps
    gnome-weather
    gnome-music
    gnome-contacts
    gnome-clocks
    gnome-characters
    gnome-logs
    gnome-connections
    gnome-photos
    epiphany
    geary
    totem
    yelp
    simple-scan
  ];

  services.gnome = {
    tinysparql.enable = false;
    localsearch.enable = false;
    gnome-online-accounts.enable = false;
    gnome-remote-desktop.enable = false;
    gnome-user-share.enable = false;
  };

  programs.dconf.enable = true;
}
