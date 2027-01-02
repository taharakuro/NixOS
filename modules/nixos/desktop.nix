{ pkgs, ... }:

{
  # dconf, polkit, порталы (gtk и gnome) и gnome-keyring включает programs.niri
  programs = {
    niri.enable = true;
    gnome-disks.enable = true; # gnome-disk-utility
  };

  services = {
    udisks2.enable = true; # монтирование дисков из nautilus/gnome-disks
    gvfs.enable = true; # нужен nautilus'у (home/packages.nix) для корзины/MTP/сетевых шар

    displayManager.noctalia-greeter = {
      enable = true;
      # модуль сам выставляет settings.cursor.{theme,path}; path должен вести в
      # <пакет>/share/icons, а не в корень пакета, как было раньше
      cursorTheme = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Ice";
      };
      settings.cursor.size = 24;
    };
  };

  environment.sessionVariables = {
    # Wayland для Chromium/Electron, в том числе запущенных из niri и лаунчера.
    # ELECTRON_OZONE_PLATFORM_HINT убран: новые версии Electron его не читают.
    NIXOS_OZONE_WL = "1";

    # Схемы GSettings для программ без wrapGApps-обёртки (сторонние бинарники
    # через nix-ld). Если таких не запускаете, блок можно удалить.
    XDG_DATA_DIRS = [
      "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
      "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    ];
  };

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    xdg-user-dirs
    xdg-user-dirs-gtk
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    font-awesome
    fira-code
  ];
}
