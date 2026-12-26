{ pkgs, ... }:

{
  programs = {
    obs-studio.enable = true;
    wireshark = {
      enable = true;
      # по умолчанию wireshark-cli; нужен полный пакет с GUI
      package = pkgs.wireshark;
    };
    amnezia-vpn.enable = true;
    nix-ld.enable = true; # запуск сторонних (не-Nix) бинарников
  };

  virtualisation = {
    waydroid = {
      enable = true;
      package = pkgs.waydroid-nftables;
    };
    vmware.host.enable = true;
    docker = {
      enable = true;
      autoPrune = {
        enable = true;
        dates = "weekly";
      };
    };
    # ВРЕМЕННО выключено: сборка aggregated-modules падает на vmmon.ko.cer /
    # vmnet.ko.cer (у внешних модулей VMware нет .cer, а nixpkgs ждёт его для
    # каждой записи modules.order). Вернуть, когда починят в nixpkgs.
    # vmware.host.enable = true;
  };

  # Только то, что нужно системе и root. Пользовательские утилиты — в home/packages.nix.
  environment.systemPackages = with pkgs; [
    vim
    git
    wget
    curl
    lm_sensors
  ];
}
