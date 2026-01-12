{ config, lib, pkgs, ... }:

{
  services.displayManager.autoLogin = {
    enable = true;
    user = "draxmen";
  };

  # GDM automatycznie wyłącza suspend przy autologinie
  services.displayManager.gdm.autoSuspend = false;

  # KRYTYCZNE: Workaround dla GDM + Wayland + autologin
  # GDM Wayland wymaga wyłączenia getty na tty1
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;
}

