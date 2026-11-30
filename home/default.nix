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

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "auto";
    # MOZ_ENABLE_WAYLAND убран: Firefox сам использует Wayland начиная с 121
  };
}
