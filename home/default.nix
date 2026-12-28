{
  imports = [
    ./packages.nix
    ./theme.nix
    ./mime.nix
    ./programs.nix
  ];

  # username и homeDirectory Home Manager берёт из users.users сам (NixOS-модуль).
  # stateVersion — версия первой установки, НЕ менять при обновлении на 26.11.
  home.stateVersion = "26.05";
}
