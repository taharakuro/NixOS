{ pkgs, ... }:

{
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        # ESP всего 512M, а поколения с разными zen-ядром/initrd занимают там
        # десятки мегабайт каждое; с запасом, чтобы /boot не переполнился
        configurationLimit = 5;
        # без LUKS правка cmdline в меню загрузки (init=/bin/sh) даёт root за секунды
        editor = false;
      };
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_zen;
    tmp.cleanOnBoot = true;
  };

  # zram — быстрый первый уровень подкачки. 14G-раздел из disko.nix остаётся
  # вторым уровнем и нужен прежде всего для гибернации (resumeDevice).
  # priority = 100 выше, чем у дискового swap, поэтому ядро сначала заполняет
  # zram. 100% ОЗУ — это лишь лимит: реально занимается только сжатый объём.
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 100;
    priority = 100;
  };
}
