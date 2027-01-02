{ username, ... }:

{
  services = {
    btrfs.autoScrub = {
      enable = true;
      # без этого скрабится каждая точка монтирования отдельно: /, /home, /nix
      # и /.snapshots — это одна и та же ФС, т.е. четыре скраба подряд
      fileSystems = [ "/" ];
    };

    fstrim.enable = true; # заодно чистит vfat-ESP, до которой discard=async не дотягивается

    snapper.configs = {
      root = {
        SUBVOLUME = "/";
        ALLOW_USERS = [ username ];
        TIMELINE_CREATE = true;
        TIMELINE_CLEANUP = true;
        TIMELINE_LIMIT_HOURLY = 5;
        TIMELINE_LIMIT_DAILY = 7;
        TIMELINE_LIMIT_WEEKLY = 4;
        TIMELINE_LIMIT_MONTHLY = 3;
        TIMELINE_LIMIT_YEARLY = 0;
      };
      # личные файлы не восстановить пересборкой системы, в отличие от /
      home = {
        SUBVOLUME = "/home";
        ALLOW_USERS = [ username ];
        TIMELINE_CREATE = true;
        TIMELINE_CLEANUP = true;
        # история короче: игры в /home быстро раздувают снапшоты
        TIMELINE_LIMIT_HOURLY = 5;
        TIMELINE_LIMIT_DAILY = 7;
        TIMELINE_LIMIT_WEEKLY = 2;
        TIMELINE_LIMIT_MONTHLY = 0;
        TIMELINE_LIMIT_YEARLY = 0;
      };
    };
  };

  # snapper требует субволюм /home/.snapshots; "v" создаёт его, если нет
  systemd.tmpfiles.rules = [ "v /home/.snapshots 0750 root root -" ];
}
