{ username, ... }:

{
  nixpkgs.config.allowUnfree = true;

  nix = {
    settings = {
      trusted-users = [
        "root"
        username
      ];
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      connect-timeout = 5;
      warn-dirty = false;
    };

    # отдельный таймер вместо auto-optimise-store: дедупликация не тормозит сборки
    optimise.automatic = true;

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };
}
