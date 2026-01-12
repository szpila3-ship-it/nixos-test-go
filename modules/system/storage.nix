{ ... }:

{
  # Dodatkowy dysk danych
  fileSystems."/mnt/data" = {
    device = "/dev/disk/by-uuid/c68b2c29-9df3-40e8-84aa-d7f2dd64aa92";
    fsType = "ext4";
    options = [
      "nofail"
      "x-systemd.automount"
      "noatime"
    ];
  };

  # Karta SD - montowanie przy starcie
  fileSystems."/mnt/sd-card" = {
    device = "/dev/disk/by-uuid/28063A090639D890";
    fsType = "ntfs-3g";
    options = [ 
      "rw" 
      "uid=1000"
      "gid=100"
      "dmask=022" 
      "fmask=133"
      "nofail"
      "x-systemd.device-timeout=10"
    ];
  };

  # Wyłącz GNOME automount TYLKO dla tej karty SD
  services.udev.extraRules = ''
    ENV{ID_FS_UUID}=="28063A090639D890", ENV{UDISKS_IGNORE}="1"
  '';

  # ZRAM - skompresowany swap w RAM
  zramSwap = {
    enable = true;
    memoryPercent = 50;
    algorithm = "zstd";
  };
}
