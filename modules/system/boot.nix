{ ... }:

{
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 1;
    editor = false;
    consoleMode = "max";
  };

  boot.loader.timeout = 5;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelParams = [
    "video=efifb:mode=1280x800"
  ];
}
