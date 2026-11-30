{ pkgs, ... }:

{
  networking.networkmanager = {
    enable = true;
    unmanaged = [ "enp116s0f3u1" ];
    plugins = with pkgs; [
      networkmanager-openvpn
      networkmanager-l2tp
    ];
  };

  networking.interfaces.enp116s0f3u1.ipv4.addresses = [{
    address = "192.168.50.1";
    prefixLength = 24;
  }];

  networking.nat = {
    enable = true;
    externalInterface = "kuro-fi2jantit";
    internalInterfaces = [ "enp116s0f3u1" ];
  };

  networking.firewall.trustedInterfaces = [ "enp116s0f3u1" ];

  services.dnsmasq = {
    enable = true;
    resolveLocalQueries = false;
    settings = {
      interface = "enp116s0f3u1";
      bind-interfaces = true;
      dhcp-range = "192.168.50.100,192.168.50.200,12h";
      no-resolv = true;
      server = [ "1.1.1.1" "8.8.8.8" ];
    };
  };
}
