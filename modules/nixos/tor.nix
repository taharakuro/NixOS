{ pkgs, ... }:
{
  services.tor = {
    enable = true;
    client = {
      enable = true;
      dns.enable = true;
    };
    settings = {
      UseBridges = true;
      ClientTransportPlugin = "obfs4 exec ${pkgs.obfs4}/bin/lyrebird";
      Bridge = [
        "obfs4 69.24.174.79:4444 A17E0D3FE22FA225EB4ACFEF242DBD1C71ED1D6B cert=4xg9Uri1mhV9PaHX7J4Uc2y/6VLdSiwJO8TQFDE8g0f0M1hGjQYfkO39h+sIw+L3vR1IeQ iat-mode=0"
        "obfs4 76.13.251.147:10502 2F9EBB42970B7593CBD6C8D20FA586091DAC4D2E cert=OEiTan+pn7dv8YUENwJhcoHrF2RlYpe9PgixmbuWNIQC2Mecn7uTmhDfE6NjIJeVnBiKJQ iat-mode=0"
        "obfs4 54.38.136.236:9628 8D393AA0FCCE95B2AA4204D08C6621CE915AC3A9 cert=Cs2piYdWApKjM4Dy9PE7Xv/cALeZcOLJt4qsxHzLv+XTimu7BK8GUPnlAXAPKiiSKgQLSA iat-mode=0"
        "obfs4 141.95.183.246:28496 A44F9C6A4528CDD4A11DB7F23411D1772D94A03B cert=9U4Nm+Oeh9/pCi6VBKRqKs0Jq2iNJaQIQcbOfTrBe0OIhBkxvCLmL+Z74D4VtK2Hph7wLw iat-mode=0"
      ];
      # выделенный SOCKS-порт, не пересекается со стандартным клиентским 9050
      # (services.tor.client.enable выше)
      SOCKSPort = [
        {
          addr = "127.0.0.1";
          port = 9063;
          flags = [ "IsolateDestAddr" "IsolateDestPort" ];
        }
      ];
      CookieAuthentication = true;
      SafeLogging = true;
      AvoidDiskWrites = true;
      HardwareAccel = true;
      ClientUseIPv4 = true;
      ClientUseIPv6 = true;
    };
  };

  environment.systemPackages = [ pkgs.torsocks ];
}
