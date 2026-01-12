{ config, pkgs, ... }:

{
  #### HANDHELD / DOTYK / SKALA ####

  services.desktopManager.gnome.extraGSettingsOverrides = ''
    [org.gnome.mutter]
    experimental-features=['scale-monitor-framebuffer']

    [org.gnome.desktop.interface]
    scaling-factor=0
    text-scaling-factor=1.25
  '';

  # Większe kursory (dotyk)
  environment.variables = {
    XCURSOR_SIZE = "48";
  };

  # Lepsza responsywność UI
  environment.sessionVariables = {
    CLUTTER_PAINT = "disable-clipped-redraws:disable-culling";
  };
}
