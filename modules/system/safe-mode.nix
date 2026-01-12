{ config, pkgs, lib, ... }:

{
  #### SAFE MODE ####

  # brak GUI
  services.xserver.enable = lib.mkForce false;

  # ❌ brak auto-loginu (hasło wymagane)
  services.displayManager.autoLogin.enable = lib.mkForce false;

  # sieć zostaje (WAŻNY średnik!)
  networking.networkmanager.enable = true;

  # minimalne narzędzia ratunkowe
  environment.systemPackages = with pkgs; [
    vim
    git
  ];
}
