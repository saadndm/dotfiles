_: {
  programs.steam = {
    enable = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
    gamescopeSession.enable = true;
  };

  hardware.xone.enable = true;
  boot.extraModprobeConfig = ''
    options xone_dongle override_mac=0x02,0x94,0x46,0xd5,0x61,0xab fw_override=0x02fe
  '';
}
