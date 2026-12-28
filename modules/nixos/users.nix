{ pkgs, username, ... }:

{
  programs.fish.enable = true;

  users.users.${username} = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
      "docker" # = root без пароля; см. rootless docker как более безопасную альтернативу
      "wireshark"
      "gamemode"
    ];
  };
}
