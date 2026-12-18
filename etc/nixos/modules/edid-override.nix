{ pkgs, ... }:

let
  edid-bin = ./files/1920x1280.bin;
in
{
  hardware.firmware = [
    (pkgs.runCommand "custom-edid" { } ''
      mkdir -p $out/lib/firmware/edid
      cp ${edid-bin} $out/lib/firmware/edid/1920x1200.bin
    '')
  ];

  # Key fix: EDID must be readable during early boot on NVIDIA
  boot.initrd.extraFiles = {
    "lib/firmware/edid/1920x1200.bin".source = edid-bin;
  };

  boot.kernelParams = [
    "drm.edid_firmware=HDMI-A-1:edid/1920x1200.bin"
    "video=HDMI-A-1:e"
  ];
}
