{
  flake.modules.nixos.juno = {
    # Juno relies on a USB NIC, this prevents flaps
    boot.kernelParams = [ "usbcore.autosuspend=-1" ];
  };
}
