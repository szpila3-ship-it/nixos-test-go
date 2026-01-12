{
  specialisation.safe.configuration = {
    system.nixos.label = "NixOS-Safe";
    imports = [ ./safe-mode.nix ];
  };
}

